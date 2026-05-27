import Foundation

enum AppConfig {
    static var supabaseURL: URL {
        guard
            let value = Bundle.main.object(forInfoDictionaryKey: "SUPABASE_URL") as? String,
            let url = URL(string: value),
            !value.isEmpty
        else {
            fatalError("Missing SUPABASE_URL in Secrets.plist (or Info.plist)")
        }
        return url
    }

    static var supabaseAnonKey: String {
        guard
            let value = Bundle.main.object(forInfoDictionaryKey: "SUPABASE_ANON_KEY") as? String,
            !value.isEmpty
        else {
            fatalError("Missing SUPABASE_ANON_KEY in Secrets.plist (or Info.plist)")
        }
        return value
    }
}
