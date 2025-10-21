//
//  HomeViewModel.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

import Foundation

@MainActor
class HomeViewModel: ObservableObject {
    @Published var nearbyUsers: [User] = []
    @Published var exploreUsers: [User] = []
    @Published var errorMessage: String?
    
    private let userService: UserServiceProtocol
    let profileManager = UserProfileManager()
    private let userDefaults = UserDefaults.standard
    private let nearbyUsersKey = "nearbyUsers"
    private let exploreUsersKey = "exploreUsers"
    
    init(userService: UserServiceProtocol = UserService()) {
        self.userService = userService
        loadCachedData()
    }
    
    func loadInitialData() async {
        if !nearbyUsers.isEmpty && !exploreUsers.isEmpty {
            return
        }
        
        await fetchData()
    }
    
    private func fetchData() async {
        guard let currentUser = profileManager.currentUser else {
            await loadCurrentUserAndFetch()
            return
        }
        
        do {
            let freshUsers = try await userService.getUsers(count: 300)
            let otherUsers = freshUsers.filter { $0.id != currentUser.id }
            var usersWithDistance: [(user: User, distance: Double)] = []
            
            for user in otherUsers {
                let distance = user.distanceFrom(user: currentUser)
                usersWithDistance.append((user: user, distance: distance))
            }
            
            usersWithDistance.sort { $0.distance < $1.distance }
            
            exploreUsers = freshUsers
            nearbyUsers = Array(usersWithDistance.prefix(20).map { $0.user })
            
            saveToCache()
            errorMessage = nil
                
        } catch {
            if !error.localizedDescription.lowercased().contains("cancelled") {
                errorMessage = "Failed to load data. Please try again."
            }
        }
    }
    
    private func loadCurrentUserAndFetch() async {
        do {
            let user = try await userService.getCurrentUser()
            profileManager.saveUser(user)
            await fetchData()
        } catch {
            if !error.localizedDescription.lowercased().contains("cancelled") {
                errorMessage = "Failed to load profile. Please try again."
            }
        }
    }
    
    private func loadCachedData() {
        if let nearbyData = userDefaults.data(forKey: nearbyUsersKey),
           let cachedNearbyUsers = try? JSONDecoder().decode([User].self, from: nearbyData) {
            nearbyUsers = cachedNearbyUsers
        }
        
        if let exploreData = userDefaults.data(forKey: exploreUsersKey),
           let cachedExploreUsers = try? JSONDecoder().decode([User].self, from: exploreData) {
            exploreUsers = cachedExploreUsers
        }
    }
    
    private func saveToCache() {
        if let nearbyData = try? JSONEncoder().encode(nearbyUsers) {
            userDefaults.set(nearbyData, forKey: nearbyUsersKey)
        }
        
        if let exploreData = try? JSONEncoder().encode(exploreUsers) {
            userDefaults.set(exploreData, forKey: exploreUsersKey)
        }
        
        userDefaults.synchronize()
    }
    
    func clearCache() {
        userDefaults.removeObject(forKey: nearbyUsersKey)
        userDefaults.removeObject(forKey: exploreUsersKey)
        nearbyUsers = []
        exploreUsers = []
        userDefaults.synchronize()
    }
}
