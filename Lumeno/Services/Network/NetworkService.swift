
//
//  NetworkServiec.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

protocol NetworkService {
    func get<T: Decodable>(_ type: T.Type, from urlString: String) async throws -> T
}
