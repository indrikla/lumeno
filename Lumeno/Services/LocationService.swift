//
//  LocationService.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

import Foundation

extension User {
    func distanceFrom(user: User) -> Double {
        let lat1 = Double(self.location.coordinates.latitude) ?? 0
        let lon1 = Double(self.location.coordinates.longitude) ?? 0
        let lat2 = Double(user.location.coordinates.latitude) ?? 0
        let lon2 = Double(user.location.coordinates.longitude) ?? 0
        
        return calculateDistance(lat1: lat1, lon1: lon1, lat2: lat2, lon2: lon2)
    }
    
    func formattedDistance(from user: User) -> String {
        let distance = distanceFrom(user: user)
        if distance < 1 {
            return "\(Int(distance * 1000)) meters away"
        } else {
            return "\(String(format: "%.1f", distance)) km away"
        }
    }
}

func calculateDistance(lat1: Double, lon1: Double, lat2: Double, lon2: Double) -> Double {
    let earthRadius = 6371.0
    
    let dLat = (lat2 - lat1) * .pi / 180.0
    let dLon = (lon2 - lon1) * .pi / 180.0
    
    let a = sin(dLat/2) * sin(dLat/2) +
            cos(lat1 * .pi / 180.0) * cos(lat2 * .pi / 180.0) *
            sin(dLon/2) * sin(dLon/2)
    
    let c = 2 * atan2(sqrt(a), sqrt(1-a))
    return earthRadius * c
}
