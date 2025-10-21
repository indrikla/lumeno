//
//  ProfileContentView.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

import SwiftUI

struct ProfileContentView: View {
    let user: User
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                AsyncImage(url: URL(string: user.picture.large)) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                } placeholder: {
                    Rectangle()
                        .fill(.quaternary)
                        .overlay {
                            Image(systemName: "person.circle.fill")
                                .font(.system(size: 60))
                                .foregroundColor(.secondary)
                        }
                }
                .frame(width: 120, height: 120)
                .clipShape(Circle())
                .shadow(radius: 8)
                
                VStack(spacing: 16) {
                    VStack(spacing: 8) {
                        Text(user.name.fullName)
                            .font(.title2)
                            .fontWeight(.semibold)
                            .multilineTextAlignment(.center)
                        
                        Text("\(user.location.country)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    VStack(spacing: 12) {
                        ContactRowView(
                            icon: "envelope.fill",
                            title: "Email",
                            value: user.email
                        )
                        
                        ContactRowView(
                            icon: "phone.fill",
                            title: "Phone",
                            value: user.phone
                        )
                    }
                    .padding(.top, 8)
                }
            }
            .padding()
        }
    }
}
