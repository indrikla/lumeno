# Social Media App

## Overview
A social media iOS application built with SwiftUI that displays user profiles fetched from the [Random User API](https://randomuser.me/).

## Features Exploration
- User Profiles Feed: displaying list of user profiles
    - List of user profiles with photos, names, and demographic information
    - <img width="276" height="605" alt="image" src="https://github.com/user-attachments/assets/dd11af53-5d97-41c8-95e9-7567ae87dfb4" />

- Proximity-Based Users Discovery 
    - Interactive map interface using MapKit
    - Discover nearby users based on coordinates data
    - <img width="279" height="611" alt="image" src="https://github.com/user-attachments/assets/7a497423-5afe-49f6-9f70-2b9de7bf5eb7" />

- Users detail view including main user's profile page
    - <img width="277" height="606" alt="image" src="https://github.com/user-attachments/assets/83a8b9b1-2940-4ca4-bc67-f948dc87e122" />

## Design Decision
### Data-Driven Feature Development
When I first read the case, the given time, as well as the API response data, I asked myself "How might we transform limited API data into a compelling social experience?"

Rather than focusing solely on aesthetic UI elements, I chose to prioritize data utilization. For me, interesting interfaces don't always need to be visually complex; they need to be functionally meaningful. By extracting maximum value from the Random User API's response structure, I created features that feel natural and purposeful.

This approach led me to implement the proximity-based users discovery feature to turn simple coordinate data into an engaging way to explore connections based on geographic location.

### Technical Implementation
Architecture Pattern: MVVM (Model-View-ViewModel)
Networking Layer: JSON parsing with Codable protocols for type safety

#### Data Persistence Challenge
During development, I discovered that the Random User API generates new profiles on each request, which meant the "main user" would change every app session. This wasn't the user experience I envisioned. So I decided to utilize UsersDefault for local storage, specifically to persist the main user's profile across sessions.

### Future Enhancement and Limitations
I've consciously focused this exploration on the "happy flow" only to demonstrate feature potential within time constraints. In a production environment, the following would be my immediate priorities: 
Phase 1: Error handling, Edge cases, User feedback
Phase 2: Enhanced networking design
Phase 3: Feature expansion mainly user interaction capabilities, advanced data processing, and personalization to enhance experience

## Installation
1. Clone the repository
2. Open `Lumeno.xcodeproj` in Xcode
3. Add https://github.com/Alamofire/Alamofire as package dependency
4. Build and run the project
