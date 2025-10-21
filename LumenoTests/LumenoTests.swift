//
//  LumenoTests.swift
//  LumenoTests
//
//  Created by Indri Klarissa Ramadhanti on 2025/10/21.
//

import XCTest
@testable import Lumeno

// MARK: - Locatxion Service Tests
final class LocationServiceTests: XCTestCase {
    
    func testDistanceCalculation_SameLocation() {
        let user1 = createMockUser(lat: "51.5074", lon: "-0.1278")
        let user2 = createMockUser(lat: "51.5074", lon: "-0.1278")
        
        let distance = user1.distanceFrom(user: user2)
        XCTAssertEqual(distance, 0, accuracy: 0.01)
    }
    
    func testDistanceCalculation_KnownDistance() {
        // London to Paris ~344 km
        let london = createMockUser(lat: "51.5074", lon: "-0.1278")
        let paris = createMockUser(lat: "48.8566", lon: "2.3522")
        
        let distance = london.distanceFrom(user: paris)
        XCTAssertEqual(distance, 344, accuracy: 10)
    }
    
    func testFormattedDistance_Meters() {
        let user1 = createMockUser(lat: "51.5074", lon: "-0.1278")
        let user2 = createMockUser(lat: "51.5084", lon: "-0.1278")
        
        let formatted = user1.formattedDistance(from: user2)
        XCTAssertTrue(formatted.contains("meters away"))
    }
    
    func testFormattedDistance_Kilometers() {
        let london = createMockUser(lat: "51.5074", lon: "-0.1278")
        let paris = createMockUser(lat: "48.8566", lon: "2.3522")
        
        let formatted = london.formattedDistance(from: paris)
        XCTAssertTrue(formatted.contains("km away"))
    }
}

// MARK: - User Profile Manager Tests
final class UserProfileManagerTests: XCTestCase {
    var sut: UserProfileManager!
    let testSuiteName = "TestUserDefaults"
    
    override func setUp() {
        super.setUp()
        UserDefaults.standard.removePersistentDomain(forName: testSuiteName)
        sut = UserProfileManager()
    }
    
    override func tearDown() {
        UserDefaults.standard.removePersistentDomain(forName: testSuiteName)
        sut = nil
        super.tearDown()
    }
    
    func testSaveUser() {
        let user = createMockUser()
        sut.saveUser(user)
        
        XCTAssertNotNil(sut.currentUser)
        XCTAssertEqual(sut.currentUser?.id, user.id)
    }
    
    func testClearUser() {
        let user = createMockUser()
        sut.saveUser(user)
        sut.clearUser()
        
        XCTAssertNil(sut.currentUser)
    }
}

// MARK: - User Service Tests
final class UserServiceTests: XCTestCase {
    var sut: UserService!
    var mockNetwork: MockNetworkService!
    
    override func setUp() {
        super.setUp()
        mockNetwork = MockNetworkService()
        sut = UserService(networkService: mockNetwork)
    }
    
    override func tearDown() {
        sut = nil
        mockNetwork = nil
        super.tearDown()
    }
    
    func testGetCurrentUser_Success() async throws {
        let mockUser = createMockUser()
        let response = RandomUserResponse(results: [mockUser])
        mockNetwork.mockData = try JSONEncoder().encode(response)
        mockNetwork.shouldSucceed = true
        
        let user = try await sut.getCurrentUser()
        XCTAssertEqual(user.id, mockUser.id)
    }
    
    func testGetCurrentUser_NoData() async {
        let response = RandomUserResponse(results: [])
        mockNetwork.mockData = try? JSONEncoder().encode(response)
        mockNetwork.shouldSucceed = true
        
        do {
            _ = try await sut.getCurrentUser()
            XCTFail("Should throw noData error")
        } catch {
            XCTAssertTrue(error is NetworkError)
        }
    }
    
    func testGetUsers() async throws {
        let users = [createMockUser(), createMockUser(uuid: "test-2")]
        let response = RandomUserResponse(results: users)
        mockNetwork.mockData = try JSONEncoder().encode(response)
        mockNetwork.shouldSucceed = true
        
        let result = try await sut.getUsers(count: 2)
        XCTAssertEqual(result.count, 2)
    }
    
    func testGetUsers_NetworkError() async {
        mockNetwork.shouldSucceed = false
        
        do {
            _ = try await sut.getUsers()
            XCTFail("Should throw network error")
        } catch {
            XCTAssertTrue(error is NetworkError)
        }
    }
}

// MARK: - Home ViewModel Tests
@MainActor
final class HomeViewModelTests: XCTestCase {
    var sut: HomeViewModel!
    var mockService: MockUserService!
    
    override func setUp() {
        super.setUp()
        mockService = MockUserService()
        sut = HomeViewModel(userService: mockService)
    }
    
    override func tearDown() {
        sut = nil
        mockService = nil
        super.tearDown()
    }
    
    func testLoadInitialData_WithCache() async {
        sut.nearbyUsers = [createMockUser()]
        sut.exploreUsers = [createMockUser()]
        
        await sut.loadInitialData()
        
        XCTAssertEqual(mockService.getUsersCallCount, 0)
    }
    
    func testRefreshAll_FetchesNewData() async {
        let users = [createMockUser(), createMockUser(uuid: "test-2")]
        mockService.mockUsers = users
        sut.profileManager.saveUser(createMockUser(lat: "0", lon: "0"))
        
        await sut.refreshAll()
        
        XCTAssertEqual(mockService.getUsersCallCount, 1)
        XCTAssertFalse(sut.exploreUsers.isEmpty)
    }
    
    func testRefreshAll_HandlesError() async {
        mockService.shouldFail = true
        sut.profileManager.saveUser(createMockUser())
        
        await sut.refreshAll()
        
        XCTAssertNotNil(sut.errorMessage)
    }
}

// MARK: - Profile ViewModel Tests
@MainActor
final class ProfileViewModelTests: XCTestCase {
    var sut: ProfileViewModel!
    var mockService: MockUserService!
    
    override func setUp() {
        super.setUp()
        mockService = MockUserService()
        sut = ProfileViewModel(userService: mockService)
    }
    
    override func tearDown() {
        sut = nil
        mockService = nil
        super.tearDown()
    }
    
    func testLoadCurrentUser_Success() async {
        let mockUser = createMockUser()
        mockService.mockCurrentUser = mockUser
        
        await sut.loadCurrentUser()
        
        XCTAssertNotNil(sut.currentUser)
        XCTAssertFalse(sut.isLoading)
    }
    
}

// MARK: - Mock Helpers
class MockUserService: UserServiceProtocol {
    var mockCurrentUser: User?
    var mockUsers: [User] = []
    var shouldFail = false
    var getCurrentUserCallCount = 0
    var getUsersCallCount = 0
    
    func getCurrentUser() async throws -> User {
        getCurrentUserCallCount += 1
        if shouldFail {
            throw NetworkError.noData
        }
        guard let user = mockCurrentUser else {
            throw NetworkError.noData
        }
        return user
    }
    
    func getUsers(count: Int = 20) async throws -> [User] {
        getUsersCallCount += 1
        if shouldFail {
            throw NetworkError.networkError(URLError(.badServerResponse))
        }
        return mockUsers
    }
}

func createMockUser(uuid: String = "test-uuid", lat: String = "51.5074", lon: String = "-0.1278") -> User {
    User(
        name: Name(first: "John", last: "Doe"),
        location: Location(
            country: "UK",
            coordinates: Coordinates(latitude: lat, longitude: lon)
        ),
        email: "john@example.com",
        login: Login(uuid: uuid),
        phone: "123-456-7890",
        picture: Picture(large: "https://example.com/large.jpg", thumbnail: "https://example.com/thumb.jpg"),
        dob: DateInfo(date: "1990-01-01", age: 34)
    )
}
