//
//  AlamofireNetworkService.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

import Alamofire
import Foundation

class AlamofireNetworkService: NetworkService {
    private let decoder = JSONDecoder()
    
    func get<T: Decodable>(_ type: T.Type, from urlString: String) async throws -> T {
        let request = AF.request(urlString, method: .get)
        
        let dataResponse = await request.validate().serializingData().response
        switch dataResponse.result {
        case .success(let data):
            do {
                return try decoder.decode(type, from: data)
            } catch {
                throw NetworkError.decodingError(error)
            }
        case .failure(let error):
            throw NetworkError.networkError(error)
        }
    }
}
