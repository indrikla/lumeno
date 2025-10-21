# Social Media App

## Overview
A social media iOS application built with SwiftUI that displays user profiles fetched from the [Random User API](https://randomuser.me/).

## Features Exploration
- User Profiles Feed: displaying list of user profiles
    - Dynamic list of user profiles with photos, names, and demographic information
    - Pull-to-refresh functionality
- Proximity-Based Users Discovery 
    - Interactive map interface using MapKit
    - Discover nearby users based on coordinates data
- Users detail view including main user's profile page
    - Persistent main user profile with UsersDefault

## Design Decision
### Data-Driven Feature Development
When I first read the case, the given time, as well as the API response data, I asked myself "How might we transform limited API data into a compelling social experience?"

Rather than focusing solely on aesthetic UI elements, I chose to prioritize data utilization. For me, interesting interfaces don't always need to be visually complex; they need to be functionally meaningful. By extracting maximum value from the Random User API's response structure, I created features that feel natural and purposeful.

This approach led me to implement the proximity-based users discovery feature to turn simple coordinate data into an engaging way to explore connections based on geographic location.

### Technical Implementation
Architecture Pattern: MVVM (Model-View-ViewModel)
Networking Layer: Custom JSON parsing with Codable protocols for type safety

#### Data Persistence Challenge
During development, I discovered that the Random User API generates new profiles on each request, which meant the "main user" would change every app session. This wasn't the user experience I envisioned. So I decided to utilize UsersDefault for local storage, specifically to persist the main user's profile across sessions.

### Future Enhancement and Limitations
I've consciously focused this exploration on the "happy flow" only to demonstrate feature potential within time constraints. In a production environment, the following would be my immediate priorities: 
Phase 1: Error handling, Edge cases, User feedback (loading)
Phase 2: Enhanced networking such as caching layer to reduce API calls, etc
Phase 3: Feature expansion mainly user interaction capabilities, advanced data processing, and personalization to enhance experience

## Installation
1. Clone the repository
2. Open `[].xcodeproj` in Xcode
3. Build and run the project
