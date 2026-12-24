import SwiftUI

class ReportViewModel: ObservableObject {
    @Published var report = ReportViolence()
    private let fireStoreManager: FireStoreManager
    
    init(fireStoreManager: FireStoreManager = FireStoreManager()) {
        self.fireStoreManager = fireStoreManager
    }
    
    func saveToFirebase() {
        fireStoreManager.saveReport(report) { error in
            if let error = error {
                print("Error saving report to Firebase: \(error.localizedDescription)")
            }
        }
    }
    
    func isReport1FormValid(selection: Bool, firstName: String, lastName: String, email: String, phoneNumber: String) -> Bool {
        selection || ReporterContact(first: firstName, last: lastName, email: email,
                                     phone: phoneNumber).isIdentified
    }

    func saveReport1Data(selection: Bool, firstName: String, lastName: String, email: String, phoneNumber: String) {
        let contact = ReporterContact(first: firstName, last: lastName, email: email, phone: phoneNumber)
        report.setReporter(anonymous: selection, contact: contact)
    }

    func isReport2FormValid(personName: String, relationship: String, frequency: String?) -> Bool {
        return !personName.isEmpty && !relationship.isEmpty && frequency != nil
    }
    
    func saveReport2Data(personName: String, relationship: String, frequency: String?) {
        report.reportedPersonName = personName
        report.relationship = relationship
        report.frequency = frequency
    }
}
