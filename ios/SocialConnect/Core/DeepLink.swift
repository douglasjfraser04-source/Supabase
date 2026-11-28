import Foundation

/// Handles `socialconnect://auth-callback` deep links from Supabase Auth.
enum DeepLink {
    static let authCallbackHost = "auth-callback"

    static func isAuthCallback(_ url: URL) -> Bool {
        url.scheme == "socialconnect" && url.host == authCallbackHost
    }
}
