//
//  NearbyUserCard.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

import SwiftUI

struct NearbyUserCard: View {
    let user: User
    let currentUser: User?
    
    var body: some View {
        NavigationLink(destination: UserDetailView(user: user)) {
            ZStack {
                // Background image
                AsyncImage(url: URL(string: user.picture.large)) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                } placeholder: {
                    Rectangle()
                        .fill(.quaternary)
                }
                .frame(width: 140, height: 180)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                
                // Gradient overlay
                LinearGradient(
                    colors: [.clear, .clear, .black.opacity(0.8)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .clipShape(RoundedRectangle(cornerRadius: 12))
                
                // User info overlay
                VStack {
                    Spacer()
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text("\(user.name.first), \(user.dob.age)")
                                .font(.headline)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                            Spacer()
                        }
                        
                        if let currentUser = currentUser {
                            Text(user.formattedDistance(from: currentUser))
                                .font(.subheadline)
                                .foregroundColor(.white.opacity(0.9))
                        } else {
                            Text("1000 miles away")
                                .font(.subheadline)
                                .foregroundColor(.white.opacity(0.9))
                        }
                    }
                    .padding(12)
                }
            }
            .frame(width: 140, height: 180)
        }
        .buttonStyle(PlainButtonStyle())
    }
}
