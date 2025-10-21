//
//  ProfileViewModel.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

import Foundation

@MainActor
class ProfileViewModel: ObservableObject {
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let userService: UserServiceProtocol
    private let profileManager = UserProfileManager()
    
    var currentUser: User? { profileManager.currentUser }
    
    init(userService: UserServiceProtocol = UserService()) {
        self.userService = userService
    }
    
    func loadCurrentUser() async {
        // If we have a saved user, show it immediately
        if profileManager.currentUser != nil {
            return
        }
        
        // Otherwise fetch from API
        isLoading = true
        errorMessage = nil
        
        do {
            let user = try await userService.getCurrentUser()
            profileManager.saveUser(user) // Save for next time
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    func refreshProfile() async {
        // Force refresh from API
        isLoading = true
        errorMessage = nil
        
        do {
            let user = try await userService.getCurrentUser()
            profileManager.saveUser(user)
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
}

//@MainActor
//class ProfileViewModel: ObservableObject {
//    @Published var currentUser: User?
//    @Published var isLoading = false
//    @Published var errorMessage: String?
//    
//    private let userService: UserServiceProtocol
//    
//    init(userService: UserServiceProtocol = UserService()) {
//        self.userService = userService
//    }
//    
//    func loadCurrentUser() async {
//        isLoading = true
//        errorMessage = nil
//        
//        do {
//            currentUser = try await userService.getCurrentUser()
//        } catch {
//            errorMessage = error.localizedDescription
//        }
//        
//        isLoading = false
//    }
//}
