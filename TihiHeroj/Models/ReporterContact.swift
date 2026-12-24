import Foundation

/// Basic form constraints only. No account or ownership verification.
struct ReporterContact {
    let first: String
    let last: String
    let email: String
    let phone: String

    init(first: String = "", last: String = "", email: String = "", phone: String = "") {
        self.first = first.trimmingCharacters(in: .whitespacesAndNewlines)
        self.last = last.trimmingCharacters(in: .whitespacesAndNewlines)
        self.email = email.trimmingCharacters(in: .whitespacesAndNewlines)
        self.phone = phone.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var normalizedPhone: String? {
        let compact = phone.filter { !" -()".contains($0) }
        let digits = compact.hasPrefix("+") ? String(compact.dropFirst()) : compact
        guard digits.allSatisfy({ $0.isASCII && $0.isNumber }) else { return nil }
        if compact.hasPrefix("+"), (8...15).contains(digits.count), !digits.hasPrefix("0") {
            return compact
        }
        if digits.hasPrefix("0"), !digits.hasPrefix("00"), (9...10).contains(digits.count) {
            return "+381" + digits.dropFirst()
        }
        if digits.hasPrefix("381"), (11...12).contains(digits.count) { return "+" + digits }
        if digits.count == 9, !digits.hasPrefix("0") { return "+381" + digits }
        return nil
    }

    var hasValidChannel: Bool {
        let emailOK = email.range(of: #"^[^\s@]+@[^\s@.]+(?:\.[^\s@.]+)+$"#,
                                  options: .regularExpression) != nil
        return (!email.isEmpty || !phone.isEmpty)
            && (email.isEmpty || emailOK)
            && (phone.isEmpty || normalizedPhone != nil)
    }

    var isIdentified: Bool { !first.isEmpty && !last.isEmpty && hasValidChannel }
}

extension ReportViolence {
    /// Switching modes clears both contact purposes, including stale follow-up fields.
    @discardableResult
    mutating func setReporter(anonymous: Bool, contact: ReporterContact) -> Bool {
        guard anonymous || contact.isIdentified else { return false }
        self.anonymous = anonymous
        name = anonymous ? "" : contact.first
        surname = anonymous ? "" : contact.last
        email = anonymous ? "" : contact.email
        mobilePhoneNumber = anonymous ? "" : (contact.normalizedPhone ?? "")
        setFollowUp(enabled: false, contact: ReporterContact())
        return true
    }

    @discardableResult
    mutating func setFollowUp(enabled: Bool, contact: ReporterContact) -> Bool {
        let allowed = enabled && !anonymous && contact.hasValidChannel
        wantToReceiveNotification = allowed
        emailToReceiveNotification = allowed ? contact.email : ""
        mobilePhoneNumberToReceiveNotification = allowed ? (contact.normalizedPhone ?? "") : ""
        return !enabled || allowed
    }
}
