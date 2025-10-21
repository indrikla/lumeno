//
//  UserProfileManager.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

import Foundation

class UserProfileManager: ObservableObject {
    @Published var currentUser: User?
    private let userDefaults = UserDefaults.standard
    private let userKey = "currentUser"
    
    init() {
        loadUser()
    }
    
    func saveUser(_ user: User) {
        if let encoded = try? JSONEncoder().encode(user) {
            userDefaults.set(encoded, forKey: userKey)
            currentUser = user
        }
    }
    
    private func loadUser() {
        if let data = userDefaults.data(forKey: userKey),
           let user = try? JSONDecoder().decode(User.self, from: data) {
            currentUser = user
        }
    }
    
    func clearUser() {
        userDefaults.removeObject(forKey: userKey)
        currentUser = nil
    }
}
