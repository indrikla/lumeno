//
//  Name.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

struct Name: Codable {
    let first: String
    let last: String
    
    var fullName: String { "\(first) \(last)" }
}
