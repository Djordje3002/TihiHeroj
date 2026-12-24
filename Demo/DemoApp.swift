import SwiftUI

@main
struct TihiHerojDemo: App {
    var body: some Scene {
        WindowGroup { ReportingDemo() }
    }
}

/// A guided walkthrough with fictitious choices only. No free-text or network path.
struct ReportingDemo: View {
    enum Step: Int, CaseIterable {
        case identity, context, review
    }

    @State private var step = Step.identity
    @State private var report = ReportViolence()
    @State private var anonymous = true
    @State private var followUp = false
    @State private var context = "School"
    private let sample = ReporterContact(first: "Demo", last: "Student", email: "demo@example.org")

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Label("Offline walkthrough", systemImage: "lock.shield.fill")
                        .font(.headline).foregroundStyle(.indigo)
                    Text("Fictional example only. Nothing is sent or saved. This demo cannot request help.")
                    ProgressView(value: Double(step.rawValue + 1), total: Double(Step.allCases.count))
                        .accessibilityLabel("Step \(step.rawValue + 1) of 3")
                }
                switch step {
                case .identity:
                    Section("Reporter") {
                        Toggle("Stay anonymous", isOn: $anonymous)
                            .accessibilityIdentifier("anonymousSwitch")
                            .onChange(of: anonymous) { value in
                                if value {
                                    followUp = false
                                    report.setReporter(anonymous: true, contact: sample)
                                }
                            }
                        if !anonymous {
                            LabeledContent("Sample name", value: sample.first + " " + sample.last)
                            Text(sample.email)
                            Toggle("Allow email follow-up", isOn: $followUp)
                                .accessibilityIdentifier("followUpSwitch")
                        }
                    }
                case .context:
                    Section("Sample setting") {
                        Picker("Location", selection: $context) {
                            ForEach(["School", "Online", "Public space"], id: \.self) { Text($0) }
                        }
                        .pickerStyle(.inline)
                    }
                case .review:
                    Section("Review only") {
                        LabeledContent("Reporter", value: report.anonymous ? "Anonymous" : report.name + " " + report.surname)
                            .accessibilityIdentifier("reviewReporter")
                        LabeledContent("Contact", value: report.email.isEmpty ? "None" : report.email)
                            .accessibilityIdentifier("reviewContact")
                        LabeledContent("Location", value: report.place)
                        LabeledContent("Follow-up", value: report.wantToReceiveNotification ? "Email" : "Off")
                    }
                }
                Section {
                    Button(step == .review ? "Finish and clear example" : "Continue", action: advance)
                        .accessibilityIdentifier("nextStep")
                    if step != .identity {
                        Button("Back") { step = step == .review ? .context : .identity }
                    }
                }
            }
            .navigationTitle("TihiHeroj")
            .toolbar { Button("Reset", action: reset) }
        }
        .tint(.indigo)
    }

    private func advance() {
        switch step {
        case .identity:
            guard report.setReporter(anonymous: anonymous, contact: sample),
                  report.setFollowUp(enabled: followUp && !anonymous, contact: sample) else { return }
            step = .context
        case .context:
            report.place = context
            step = .review
        case .review:
            reset()
        }
    }

    private func reset() {
        report = ReportViolence()
        anonymous = true
        followUp = false
        context = "School"
        step = .identity
    }
}
