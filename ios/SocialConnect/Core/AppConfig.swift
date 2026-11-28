import Foundation

/// Reads Supabase config from Config.xcconfig (git-ignored).
/// Never hard-code keys in source. Create Config.xcconfig from Config.xcconfig.example.
enum AppConfig {
    static var supabaseURL: String {
        string(for: "SUPABASE_URL") ?? "http://127.0.0.1:54321"
    }

    static var supabaseAnonKey: String {
        string(for: "SUPABASE_ANON_KEY") ?? ""
    }

    private static func string(for key: String) -> String? {
        Bundle.main.object(forInfoDictionaryKey: key) as? String
    }
}
