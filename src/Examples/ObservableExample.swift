// ObservableExample.swift
// Nexus-iOS - Modern @Observable Pattern
// iOS 17+ / macOS 14+

import SwiftUI

// MARK: - Modern @Observable Pattern (iOS 17+)

/// This is the RECOMMENDED way to create observable state in iOS 17+.
/// Use @Observable macro instead of ObservableObject.
@Observable
class UserProfile {
    var name: String = ""
    var email: String = ""
    var avatarURL: URL?
    var preferences: UserPreferences = UserPreferences()
    
    // Computed property - automatically notifies observers
    var displayName: String {
        name.isEmpty ? "Guest" : name
    }
    
    // Async method with modern concurrency
    func loadProfile() async throws {
        let data = try await URLSession.shared.data(from: profileURL)
        // Decode and update...
    }
}

struct UserPreferences {
    var theme: Theme = .system
    var notificationsEnabled: Bool = true
    var language: Locale.Language = .init(identifier: "en")
}

enum Theme: String, CaseIterable {
    case light, dark, system
}

// MARK: - View Using @Observable

struct ProfileView: View {
    @State private var profile = UserProfile()
    
    var body: some View {
        VStack(spacing: 20) {
            Text(profile.displayName)
                .font(.largeTitle)
            
            TextField("Name", text: $profile.name)
            TextField("Email", text: $profile.email)
        }
        .padding()
        .task {
            try? await profile.loadProfile()
        }
    }
}

// MARK: - Legacy ObservableObject (AVOID)

/// DON'T USE THIS PATTERN IN NEW CODE.
/// This is for reference only - use @Observable instead.
class LegacyProfileViewModel: ObservableObject {
    @Published var name: String = ""
    @Published var email: String = ""
    
    func loadProfile() {
        // Old Combine-based approach
    }
}

// MARK: - Preview Provider

#Preview {
    ProfileView()
}