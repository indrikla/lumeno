//
//  ProfileView.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

import SwiftUI

struct ProfileView: View {
    @StateObject private var viewModel = ProfileViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                if viewModel.isLoading {
                    VStack(spacing: 16) {
                        ProgressView()
                            .scaleEffect(1.2)
                        Text("Loading profile...")
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if let user = viewModel.currentUser {
                    ProfileContentView(user: user)
                } else if let errorMessage = viewModel.errorMessage {
                    ErrorView(
                        title: "Profile Unavailable",
                        message: errorMessage,
                        retryAction: {
                            Task {
                                await viewModel.loadCurrentUser()
                            }
                        }
                    )
                } else {
                    EmptyStateView(
                        title: "No Profile",
                        message: "Tap to load your profile",
                        action: {
                            Task {
                                await viewModel.loadCurrentUser()
                            }
                        }
                    )
                }
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.large)
            .task {
                await viewModel.loadCurrentUser()
            }
            .refreshable {
                await viewModel.loadCurrentUser()
            }
        }
    }
}
