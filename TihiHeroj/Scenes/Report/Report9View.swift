import SwiftUI

struct Report9View: View {
    @Binding var path: [AppScreen]
    @EnvironmentObject var viewModel: ReportViewModel
    @State private var wantsUpdates = false
    @State private var email = ""
    @State private var phone = ""

    private var enabled: Bool { wantsUpdates && !viewModel.report.anonymous }
    private var contact: ReporterContact { ReporterContact(email: email, phone: phone) }

    var body: some View {
        VStack(spacing: 0) {
            ReportTopNav(path: $path, screenNumber: 9)
            ScrollView {
                VStack(spacing: 20) {
                    TitleView(text: "Обавештење о статусу пријаве")
                    if viewModel.report.anonymous {
                        Text("За анонимну пријаву не тражимо контакт за обавештења.")
                    } else {
                        Toggle("Желим обавештења о пријави", isOn: $wantsUpdates)
                            .onChange(of: wantsUpdates) { value in
                                if !value {
                                    email = ""
                                    phone = ""
                                    viewModel.report.setFollowUp(enabled: false, contact: contact)
                                }
                            }
                    }
                    if enabled {
                        CardView {
                            InputView(label: "Мејл адреса", text: $email, iconName: "mail-icon",
                                      bottomText: "(Мејл или телефон)")
                            InputView(label: "Број телефона", text: $phone, iconName: "telephone-icon",
                                      bottomText: "(Мејл или телефон)")
                        }
                    }
                    NextStepButton(
                        isEnabled: !enabled || contact.hasValidChannel,
                        action: {
                            guard viewModel.report.setFollowUp(enabled: enabled, contact: contact) else { return }
                            if !path.contains(.reportScreen10) { path.append(.reportScreen10) }
                        },
                        title: Text("Следећи корак"),
                        arrow: true
                    )
                }
                .padding()
            }
            .background(Color.thunder100)
            .navigationBarHidden(true)
        }
    }
}
