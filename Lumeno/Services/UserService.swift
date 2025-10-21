//
//  UserService.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

class UserService: UserServiceProtocol {
    private let networkService: NetworkService
    
    init(networkService: NetworkService = URLSessionNetworkService()) {
        self.networkService = networkService
    }
    
    func getCurrentUser() async throws -> User {
        let response = try await networkService.get(
            RandomUserResponse.self,
            from: APIEndpoint.currentUser.urlString
        )
        guard let user = response.results.first else {
            throw NetworkError.noData
        }
        return user
    }
    
    func getUsers(count: Int) async throws -> [User] {
        let response = try await networkService.get(
            RandomUserResponse.self,
            from: APIEndpoint.users(count: count).urlString
        )
        return response.results
    }
}
