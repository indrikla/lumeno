//
//  UsersDetailView.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

import SwiftUI

struct UserDetailView: View {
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
                                .font(.system(size: 70))
                                .foregroundColor(.secondary)
                        }
                }
                .frame(width: 150, height: 150)
                .clipShape(Circle()) 
                .shadow(radius: 10)
                
                // User Info
                VStack(spacing: 16) {
                    VStack(spacing: 8) {
                        Text(user.name.fullName)
                            .font(.title)
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                        
                        Text("\(user.location.country)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    Divider()
                    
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
                }
                .padding(.horizontal)
                
                Spacer(minLength: 32)
            }
            .padding()
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
