//
//  MapView.swift
//  Lumeno
//
//  Created by Indri Klarissa Ramadhanti on 21/10/25.
//

import SwiftUI
import MapKit

struct MapView: View {
    let users: [User]
    let currentUser: User?
    
    @State private var position = MapCameraPosition.automatic
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Map(position: $position) {
                    ForEach(allUsers) { user in
                        Annotation(user.user.name.first, coordinate: user.coordinate) {
                            UserMapPin(user: user.user, isCurrentUser: user.id == currentUser?.id)
                        }
                    }
                }
                .ignoresSafeArea()
                
                VStack {
                    HStack {
                        Button(action: {
                            dismiss()
                        }) {
                            Image(systemName: "chevron.left")
                                .font(.title2)
                                .foregroundColor(.primary)
                                .padding(12)
                                .background(.regularMaterial, in: Circle())
                        }
                        .padding(.top, 10)
                        .padding(.leading, 16)
                        
                        Spacer()
                    }
                    Spacer()
                }
                
                VStack {
                    Spacer()
                    
                    ScrollView {
                        LazyVStack(spacing: 0) {
                            if let currentUser = currentUser {
                                MapUserListRow(user: currentUser, onTap: {
                                    moveMapToUser(currentUser)
                                }, isCurrentUser: true)
                                
                                if !users.isEmpty {
                                    Divider()
                                        .padding(.leading, 82)
                                }
                            }
                            
                            ForEach(users) { user in
                                MapUserListRow(user: user, onTap: {
                                    moveMapToUser(user)
                                }, isCurrentUser: false)
                                
                                if user.id != users.last?.id {
                                    Divider()
                                        .padding(.leading, 82)
                                }
                            }
                        }
                    }
                    .frame(height: geometry.size.height * 0.35)
                    .background(Color(.systemBackground))
                }
            }
        }
        .navigationBarHidden(true)
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .tabBar)
        .onAppear {
            setupMapPosition()
        }
    }
    
    private func moveMapToUser(_ user: User) {
        let lat = Double(user.location.coordinates.latitude) ?? 0
        let lon = Double(user.location.coordinates.longitude) ?? 0
        
        withAnimation(.easeInOut(duration: 1.0)) {
            position = MapCameraPosition.region(
                MKCoordinateRegion(
                    center: CLLocationCoordinate2D(latitude: lat, longitude: lon),
                    span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                )
            )
        }
    }
    
    private var allUsers: [MapUser] {
        var mapUsers: [MapUser] = []
        
        if let currentUser = currentUser {
            mapUsers.append(MapUser(
                id: currentUser.id,
                coordinate: CLLocationCoordinate2D(
                    latitude: Double(currentUser.location.coordinates.latitude) ?? 0,
                    longitude: Double(currentUser.location.coordinates.longitude) ?? 0
                ),
                user: currentUser
            ))
        }
        
        let nearbyMapUsers = users.map { user in
            MapUser(
                id: user.id,
                coordinate: CLLocationCoordinate2D(
                    latitude: Double(user.location.coordinates.latitude) ?? 0,
                    longitude: Double(user.location.coordinates.longitude) ?? 0
                ),
                user: user
            )
        }
        
        mapUsers.append(contentsOf: nearbyMapUsers)
        return mapUsers
    }
    
    private func setupMapPosition() {
        if let currentUser = currentUser {
            let lat = Double(currentUser.location.coordinates.latitude) ?? 51.5074
            let lon = Double(currentUser.location.coordinates.longitude) ?? -0.1278
            
            position = MapCameraPosition.region(
                MKCoordinateRegion(
                    center: CLLocationCoordinate2D(latitude: lat, longitude: lon),
                    span: MKCoordinateSpan(latitudeDelta: 5.0, longitudeDelta: 5.0)
                )
            )
        } else {
            position = MapCameraPosition.region(
                MKCoordinateRegion(
                    center: CLLocationCoordinate2D(latitude: 51.5074, longitude: -0.1278),
                    span: MKCoordinateSpan(latitudeDelta: 10.0, longitudeDelta: 10.0)
                )
            )
        }
    }
}

struct MapUser: Identifiable {
    let id: String
    let coordinate: CLLocationCoordinate2D
    let user: User
}
