import Foundation
import Supabase

@MainActor
final class AuthViewModel: ObservableObject {
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var isAuthenticated = false
    @Published var userEmail = ""
    @Published var userId: UUID?

    private let client = SupabaseManager.shared.client

    func refreshSession() async {
        do {
            let session = try await client.auth.session
            isAuthenticated = true
            userEmail = session.user.email ?? ""
            userId = session.user.id
        } catch {
            isAuthenticated = false
            userEmail = ""
            userId = nil
        }
    }

    func signUp(email: String, password: String, displayName: String) async {
        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Email and password are required."
            return
        }

        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            try await client.auth.signUp(
                email: email,
                password: password,
                data: ["display_name": .string(displayName)]
            )
            await refreshSession()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func signIn(email: String, password: String) async {
        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Email and password are required."
            return
        }

        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            try await client.auth.signIn(email: email, password: password)
            await refreshSession()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func signOut() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            try await client.auth.signOut()
            isAuthenticated = false
            userEmail = ""
            userId = nil
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
