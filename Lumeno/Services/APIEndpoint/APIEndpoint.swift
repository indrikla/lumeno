//
//  APIEndpoint.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

enum APIEndpoint {
    case currentUser
    case users(count: Int)
    
    private var baseURL: String {
        "https://randomuser.me/api"
    }
    
    var urlString: String {
        switch self {
        case .currentUser:
            return "\(baseURL)/?results=1"
        case .users(let count):
            return "\(baseURL)/?results=\(count)"
        }
    }
}
