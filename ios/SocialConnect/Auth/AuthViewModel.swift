import Foundation
import Supabase

@MainActor
final class AuthViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var username = ""
    @Published var displayName = ""
    @Published var errorMessage: String?
    @Published var isLoading = false
    @Published var isSignedIn = false

    private let client: SupabaseClient

    init(client: SupabaseClient = SupabaseClientFactory.shared) {
        self.client = client
        Task { await refreshSession() }
    }

    func refreshSession() async {
        do {
            _ = try await client.auth.session()
            isSignedIn = true
        } catch {
            isSignedIn = false
        }
    }

    func signUp() async {
        guard let usernameErr = Validation.usernameError(username),
              let nameErr = Validation.displayNameError(displayName) else {
            errorMessage = Validation.usernameError(username) ?? Validation.displayNameError(displayName)
            return
        }
        _ = usernameErr; _ = nameErr
        isLoading = true
        defer { isLoading = false }
        do {
            _ = try await client.auth.signUp(
                email: email.trimmingCharacters(in: .whitespacesAndNewlines),
                password: password,
                data: ["username": AnyJSON.string(username.trimmingCharacters(in: .whitespacesAndNewlines)),
                       "display_name": AnyJSON.string(displayName.trimmingCharacters(in: .whitespacesAndNewlines))]
            )
            errorMessage = "Check your email to confirm your account, then log in."
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func signIn() async {
        isLoading = true
        defer { isLoading = false }
        do {
            _ = try await client.auth.signIn(email: email.trimmingCharacters(in: .whitespacesAndNewlines), password: password)
            isSignedIn = true
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func signOut() async {
        do {
            try await client.auth.signOut()
            isSignedIn = false
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func handleDeepLink(_ url: URL) async {
        guard DeepLink.isAuthCallback(url) else { return }
        do {
            try await client.auth.handle(url)
            await refreshSession()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
