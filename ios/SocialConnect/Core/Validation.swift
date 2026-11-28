import Foundation

/// Shared validation rules. Keep in sync with Android Validation.kt and CONTRIBUTING.md.
enum Validation {
    static func usernameError(_ username: String) -> String? {
        let trimmed = username.trimmingCharacters(in: .whitespacesAndNewlines)
        guard (3...30).contains(trimmed.count) else {
            return "Username must be 3–30 characters."
        }
        guard trimmed.range(of: "^[a-z][a-z0-9_]*$", options: .regularExpression) != nil else {
            return "Username must start with a letter and use lowercase letters, digits, or _."
        }
        return nil
    }

    static func displayNameError(_ name: String) -> String? {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty, trimmed.count <= 50 else {
            return "Display name must be 1–50 characters."
        }
        return nil
    }

    static func bioError(_ bio: String) -> String? {
        bio.count <= 160 ? nil : "Bio must be 160 characters or fewer."
    }

    static func postContentError(_ content: String) -> String? {
        let trimmed = content.trimmingCharacters(in: .whitespacesAndNewlines)
        guard (1...500).contains(trimmed.count) else {
            return "Post must be 1–500 characters."
        }
        return nil
    }

    static func commentError(_ body: String) -> String? {
        let trimmed = body.trimmingCharacters(in: .whitespacesAndNewlines)
        guard (1...280).contains(trimmed.count) else {
            return "Comment must be 1–280 characters."
        }
        return nil
    }
}
