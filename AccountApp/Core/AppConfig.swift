import Foundation

enum AppConfig {
    private static let secrets: [String: Any] = {
        guard
            let url = Bundle.main.url(forResource: "Secrets", withExtension: "plist"),
            let dict = NSDictionary(contentsOf: url) as? [String: Any]
        else {
            return [:]
        }
        return dict
    }()

    private static func value(for key: String) -> String? {
        if let value = secrets[key] as? String, !value.isEmpty {
            return value
        }
        if let value = Bundle.main.object(forInfoDictionaryKey: key) as? String, !value.isEmpty {
            return value
        }
        return nil
    }

    static var supabaseURL: URL {
        guard
            let value = value(for: "SUPABASE_URL"),
            let url = URL(string: value),
            !value.isEmpty
        else {
            fatalError("Missing SUPABASE_URL in Secrets.plist (or Info.plist)")
        }
        return url
    }

    static var supabaseAnonKey: String {
        guard
            let value = value(for: "SUPABASE_ANON_KEY"),
            !value.isEmpty
        else {
            fatalError("Missing SUPABASE_ANON_KEY in Secrets.plist (or Info.plist)")
        }
        return value
    }
}
