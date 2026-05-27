import SwiftUI

struct AccountView: View {
    @ObservedObject var authViewModel: AuthViewModel
    @StateObject private var profileViewModel = ProfileViewModel()

    var body: some View {
        NavigationStack {
            List {
                Section("User") {
                    Text(authViewModel.userEmail)
                    if let userId = authViewModel.userId {
                        Text(userId.uuidString)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }

                if let profile = profileViewModel.profile {
                    Section("Profile") {
                        Text(profile.displayName?.isEmpty == false ? profile.displayName! : "No display name")
                        Text(profile.email ?? "No email")
                        if let createdAt = profile.createdAt {
                            Text(createdAt.formatted(date: .abbreviated, time: .shortened))
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                if let error = profileViewModel.errorMessage {
                    Section("Error") {
                        Text(error).foregroundStyle(.red)
                    }
                }

                Section {
                    Button("Sign Out", role: .destructive) {
                        Task { await authViewModel.signOut() }
                    }
                }
            }
            .overlay {
                if profileViewModel.isLoading {
                    ProgressView("Loading profile...")
                }
            }
            .navigationTitle("My Account")
            .task {
                if let userId = authViewModel.userId {
                    await profileViewModel.loadProfile(userId: userId)
                }
            }
            .refreshable {
                if let userId = authViewModel.userId {
                    await profileViewModel.loadProfile(userId: userId)
                }
            }
        }
    }
}
