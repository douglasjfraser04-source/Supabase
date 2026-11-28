import Foundation
import Supabase

/// Single shared Supabase client. Uses the anon key only — never the service_role key.
enum SupabaseClientFactory {
    static let shared: SupabaseClient = {
        guard let url = URL(string: AppConfig.supabaseURL),
              !AppConfig.supabaseAnonKey.isEmpty else {
            fatalError("Missing SUPABASE_URL / SUPABASE_ANON_KEY. Create Config.xcconfig from Config.xcconfig.example.")
        }
        return SupabaseClient(supabaseURL: url, supabaseKey: AppConfig.supabaseAnonKey)
    }()
}
