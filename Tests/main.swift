import Foundation

var report = ReportViolence()
let person = ReporterContact(first: " Demo ", last: " Student ", email: " user@example.org ")
precondition(report.setReporter(anonymous: false, contact: person))
precondition(report.name == "Demo" && report.surname == "Student" && report.email == "user@example.org")
let phone = ReporterContact(first: "A", last: "B", phone: "060 000 0000")
precondition(phone.isIdentified && phone.normalizedPhone == "+381600000000")
precondition(ReporterContact(phone: "+381 60 000 0000").normalizedPhone == phone.normalizedPhone)
precondition(ReporterContact(phone: "381600000000").normalizedPhone == phone.normalizedPhone)
for bad in ["", "   ", "++381600000000", "060abc0000000", "123", "000000000"] {
    precondition(!ReporterContact(phone: bad).hasValidChannel)
}
for bad in [" ", "abc@", "a@@example.org", "a@b..org", "a b@example.org"] {
    precondition(!ReporterContact(email: bad).hasValidChannel)
}
precondition(!ReporterContact(first: " ", last: "X", email: person.email).isIdentified)
precondition(report.setFollowUp(enabled: true, contact: phone))
precondition(report.setFollowUp(enabled: false, contact: phone))
precondition(report.mobilePhoneNumberToReceiveNotification.isEmpty)
precondition(report.setFollowUp(enabled: true, contact: person))
precondition(report.setReporter(anonymous: true, contact: person))
precondition(!report.setFollowUp(enabled: true, contact: person))
precondition(!report.setReporter(anonymous: false, contact: ReporterContact()))
let data = try JSONEncoder().encode(report)
let decoded = try JSONDecoder().decode(ReportViolence.self, from: data)
precondition(decoded.id == report.id && decoded.anonymous && !decoded.wantToReceiveNotification)
precondition([decoded.name, decoded.surname, decoded.email, decoded.mobilePhoneNumber,
              decoded.emailToReceiveNotification, decoded.mobilePhoneNumberToReceiveNotification]
             .allSatisfy(\.isEmpty))
print("Passed reporter validation, opt-out, anonymous transition and Codable round trip")
