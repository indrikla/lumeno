//
//  HomeView.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 32) {
                    // Near you Section
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text("Near you")
                                .font(.title2)
                                .fontWeight(.semibold)
                            
                            Spacer()
                            
                            NavigationLink(destination: MapView(users: viewModel.nearbyUsers, currentUser: viewModel.profileManager.currentUser)) {
                                Text("See map")
                                    .font(.subheadline)
                                    .foregroundColor(.blue)
                            }
                        }
                        .padding(.horizontal)
                        
                        if viewModel.nearbyUsers.isEmpty {
                            Text("No nearby users found")
                                .foregroundColor(.secondary)
                                .padding(.horizontal)
                        } else {
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 12) {
                                    ForEach(viewModel.nearbyUsers) { user in
                                        NearbyUserCard(user: user, currentUser: viewModel.profileManager.currentUser)
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                    }
                    
                    // Discover new people Section
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Discover new people")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .padding(.horizontal)
                        
                        if viewModel.exploreUsers.isEmpty {
                            Text("No users to explore")
                                .foregroundColor(.secondary)
                                .padding(.horizontal)
                        } else {
                            LazyVStack(spacing: 0) {
                                ForEach(viewModel.exploreUsers) { user in
                                    NavigationLink(destination: UserDetailView(user: user)) {
                                        DiscoverUserRow(user: user)
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                    
                                    if user.id != viewModel.exploreUsers.last?.id {
                                        Divider()
                                            .padding(.leading, 82)
                                    }
                                }
                            }
                            .background(Color(.systemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .padding(.horizontal)
                        }
                    }
                    
                    if let errorMessage = viewModel.errorMessage {
                        VStack(spacing: 12) {
                            Text("Error: \(errorMessage)")
                                .foregroundColor(.red)
                                .multilineTextAlignment(.center)
                            
                            Button("Retry") {
                                Task {
                                    await viewModel.loadInitialData()
                                }
                            }
                            .buttonStyle(.borderedProminent)
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical)
            }
            .navigationTitle("Explore")
            .navigationBarTitleDisplayMode(.large)
            .toolbar(.visible, for: .tabBar)
            .task {
                await viewModel.loadInitialData()
            }
        }
    }
}
