//
//  UserMapPin.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

import SwiftUI

struct UserMapPin: View {
    let user: User
    let isCurrentUser: Bool
    
    var body: some View {
        AsyncImage(url: URL(string: user.picture.thumbnail)) { image in
            image
                .resizable()
                .aspectRatio(contentMode: .fill)
        } placeholder: {
            Circle()
                .fill(.quaternary)
                .overlay {
                    Image(systemName: "person.fill")
                        .foregroundColor(.secondary)
                }
        }
        .frame(width: 50, height: 50)
        .clipShape(Circle())
        .overlay(
            Circle()
                .stroke(isCurrentUser ? Color.pink : Color.white, lineWidth: 3)
        )
        .shadow(color: .black.opacity(0.3), radius: 3, x: 0, y: 2)
    }
}
