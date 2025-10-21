//
//  MockNetworkService.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

import Foundation

class MockNetworkService: NetworkService {
    var shouldSucceed = true
    var mockData: Data?
    
    func get<T: Decodable>(_ type: T.Type, from urlString: String) async throws -> T {
        if !shouldSucceed {
            throw NetworkError.networkError(URLError(.badServerResponse))
        }
        
        guard let data = mockData else {
            throw NetworkError.noData
        }
        
        do {
            return try JSONDecoder().decode(type, from: data)
        } catch {
            throw NetworkError.decodingError(error)
        }
    }
}
