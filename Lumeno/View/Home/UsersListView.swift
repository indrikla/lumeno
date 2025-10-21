//
//  UsersListView.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

import SwiftUI

struct UsersListView: View {
    @StateObject private var viewModel = UsersListViewModel()
    
    var body: some View {
        NavigationView {
            Group {
                if viewModel.isLoading && viewModel.users.isEmpty {
                    VStack(spacing: 16) {
                        ProgressView()
                            .scaleEffect(1.2)
                        Text("Loading users...")
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if viewModel.users.isEmpty && viewModel.errorMessage != nil {
                    ErrorView(
                        title: "Users Unavailable",
                        message: viewModel.errorMessage ?? "Unknown error",
                        retryAction: {
                            Task {
                                await viewModel.loadUsers()
                            }
                        }
                    )
                } else {
                    List(viewModel.users) { user in
                        NavigationLink(destination: UserDetailView(user: user)) {
                            UserRowView(user: user)
                        }
                    }
                    .listStyle(.insetGrouped)
                }
            }
            .navigationTitle("Users")
            .navigationBarTitleDisplayMode(.large)
            .task {
                await viewModel.loadUsers()
            }
            .refreshable {
                await viewModel.refreshUsers()
            }
        }
    }
}
//struct UsersListView: View {
//    @StateObject private var viewModel = UsersListViewModel()
//    
//    var body: some View {
//        NavigationView {
//            Group {
//                if viewModel.isLoading && viewModel.users.isEmpty {
//                    VStack(spacing: 16) {
//                        ProgressView()
//                            .scaleEffect(1.2)
//                        Text("Loading users...")
//                            .foregroundColor(.secondary)
//                    }
//                    .frame(maxWidth: .infinity, maxHeight: .infinity)
//                } else if viewModel.users.isEmpty && viewModel.errorMessage != nil {
//                    ErrorView(
//                        title: "Users Unavailable",
//                        message: viewModel.errorMessage ?? "Unknown error",
//                        retryAction: {
//                            Task {
//                                await viewModel.loadUsers()
//                            }
//                        }
//                    )
//                } else {
//                    List(viewModel.users) { user in
//                        NavigationLink(destination: UserDetailView(user: user)) {
//                            UserRowView(user: user)
//                        }
//                    }
//                    .listStyle(.insetGrouped)
//                }
//            }
//            .navigationTitle("Users")
//            .navigationBarTitleDisplayMode(.large)
//            .task {
//                await viewModel.loadUsers()
//            }
//            .refreshable {
//                await viewModel.refreshUsers()
//            }
//        }
//    }
//}
