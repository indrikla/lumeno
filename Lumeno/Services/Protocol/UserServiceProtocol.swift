//
//  UserServiceProtocol.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

protocol UserServiceProtocol {
    func getCurrentUser() async throws -> User
    func getUsers(count: Int) async throws -> [User]
}
