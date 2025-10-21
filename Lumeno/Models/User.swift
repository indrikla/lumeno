//
//  User.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

struct User: Codable, Identifiable {
    let name: Name
    let location: Location
    let email: String
    let login: Login
    let phone: String
    let picture: Picture
    let dob: DateInfo  
    
    var id: String { login.uuid }
}
