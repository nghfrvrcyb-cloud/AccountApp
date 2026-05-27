import Foundation
import Supabase

@MainActor
final class ProfileViewModel: ObservableObject {
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var profile: Profile?

    private let client = SupabaseManager.shared.client

    func loadProfile(userId: UUID) async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            let response: Profile = try await client
                .from("profiles")
                .select()
                .eq("id", value: userId.uuidString)
                .single()
                .execute()
                .value
            profile = response
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
