//
//  MapUserListRow 2.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

import SwiftUI

struct MapUserListRow: View {
    let user: User
    let onTap: () -> Void
    let isCurrentUser: Bool
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 16) {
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
                
                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 8) {
                        if isCurrentUser {
                            Text("You")
                                .font(.headline)
                                .foregroundColor(.primary)
                        } else {
                            Text("\(user.name.first) \(user.name.last), \(user.dob.age)")
                                .font(.headline)
                                .foregroundColor(.primary)
                        }
                    }
                    
                    Text(user.location.country)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .contentShape(Rectangle())
        }
        .buttonStyle(PlainButtonStyle())
    }
}
