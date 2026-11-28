import SwiftUI

struct Profile: Identifiable, Decodable {
    let id: UUID
    let username: String
    let display_name: String
    let avatar_url: String?
    let bio: String
}

struct ProfileView: View {
    @State private var profile: Profile?
    @State private var errorMessage: String?

    var body: some View {
        NavigationStack {
            List {
                if let profile {
                    Section("Profile") {
                        Text(profile.display_name).font(.headline)
                        Text("@\(profile.username)").foregroundStyle(.secondary)
                        if !profile.bio.isEmpty { Text(profile.bio) }
                    }
                }
                if let error = errorMessage {
                    Text(error).foregroundStyle(.red)
                }
            }
            .navigationTitle("Profile")
            .task { await loadProfile() }
        }
    }

    private func loadProfile() async {
        do {
            let session = try await SupabaseClientFactory.shared.auth.session()
            profile = try await SupabaseClientFactory.shared.database
                .from("profiles")
                .select()
                .eq("id", value: session.user.id.uuidString)
                .single()
                .execute().value
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

#Preview { ProfileView() }
