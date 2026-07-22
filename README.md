<div align="center">

# TihiHeroj

**A privacy-conscious SwiftUI concept for guided violence reporting, safety information, and multilingual support.**

![Swift](https://img.shields.io/badge/Swift-SwiftUI-F05138?logo=swift&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-Firestore-FFCA28?logo=firebase&logoColor=111827)
![Languages](https://img.shields.io/badge/localization-English%20%7C%20Serbian-8B5A8C)
![Status](https://img.shields.io/badge/status-source%20snapshot-6B7280)

<img src="FigmaTihiHeroj-1.png" alt="TihiHeroj report-flow designs showing the introduction and first guided reporting step" width="100%">

</div>

> [!IMPORTANT]
> This repository is a **portfolio and source snapshot**, not a monitored reporting service or a clone-and-run production app. It does not include the original Xcode project, Firebase configuration and rules, several reusable UI components, the Firestore service layer, or all referenced font assets. If someone may be in immediate danger, contact the appropriate local emergency service instead of relying on this prototype.

## Product idea

TihiHeroj explores how a mobile experience can make a difficult reporting process more understandable and less intimidating. The design breaks a long incident form into small, clearly explained steps, lets a reporter choose whether to identify themselves, and keeps educational and support content near the reporting flow.

The prototype was developed during a SwiftyLabs course in collaboration with the City of Vranje and KZM Vranje (Office for Young People).

## What the snapshot demonstrates

| Area | Included in this repository |
| --- | --- |
| Guided reporting | A multi-step SwiftUI questionnaire covering reporter details, incident context, people involved, description, prior reporting, and follow-up preferences |
| Optional anonymity | Form state and validation for anonymous or identified submissions |
| Evidence experience | Camera/gallery selection UI and attachment modeling; cloud upload is still a placeholder |
| Data model | A Codable <code>ReportViolence</code> model shaped for Firestore persistence |
| Safety content | Home, news/video, SOS, onboarding, and settings concepts |
| Localization | English and Serbian string catalogs plus language-selection UI assets |
| Product design | End-to-end Figma flows and a recorded walkthrough |

## Experience map

~~~mermaid
flowchart LR
    A[Onboarding] --> B[Home]
    B --> C[Guided report]
    C --> D[Reporter choice]
    D --> E[Incident details]
    E --> F[Description and evidence]
    F --> G[Prior reports and follow-up]
    G --> H[Confirmation]
    B --> I[News and videos]
    B --> J[SOS resources]
    B --> K[Language and settings]
~~~

## Design walkthrough

The complete prototype flow is available in the [Vimeo demo](https://vimeo.com/1106608482).

<p align="center">
  <img src="FullAppDesign.png" alt="Full TihiHeroj product map with onboarding, reporting, news, video, SOS, and settings flows" width="100%">
  <br>
  <sub>Full product map from the original design work.</sub>
</p>

## Implementation snapshot

The repository contains approximately **2,300 lines across 32 Swift files**, together with the original image sets and localization resources.

- **UI:** SwiftUI navigation, forms, reusable cards, custom pickers, onboarding, and settings
- **State:** <code>ObservableObject</code> report state shared across the questionnaire
- **Persistence direction:** Firebase Core and Firestore
- **Additional package reference:** <code>SwiftUIFlowLayout</code>
- **Platform APIs:** WebKit and <code>UIImagePickerController</code>

### What is intentionally missing

The checked-in files are not sufficient for a successful Xcode build on their own:

- no Xcode project or package-resolution metadata
- no <code>GoogleService-Info.plist</code> or Firestore security rules
- no <code>FireStoreManager</code> implementation
- several shared views referenced by the report screens are absent
- custom Golos font files referenced by <code>Info.plist</code> are absent
- attachment upload and document picking are not implemented

Calling these gaps out is important: the repository should be evaluated as a product case study and partial implementation, not as a deployable safety system.

## Reconstructing the prototype

If you have access to the missing original files:

1. Create an iOS SwiftUI app target in Xcode and add the <code>TihiHeroj/</code> sources and assets with target membership enabled.
2. Add the Firebase iOS SDK (<code>FirebaseCore</code> and <code>FirebaseFirestore</code>) and <code>SwiftUIFlowLayout</code> through Swift Package Manager.
3. Restore the missing shared components and Firestore service layer.
4. Add your own <code>GoogleService-Info.plist</code>; never commit that environment-specific file.
5. Add camera and photo-library usage descriptions before enabling evidence capture.
6. Configure restrictive Firestore rules, server-side authorization, retention, and audit behavior before any real data is accepted.

The original deployment target is not preserved. The source uses APIs available in modern SwiftUI; iOS 16+ is a practical reconstruction baseline.

## Privacy and safety considerations

An “anonymous” toggle in the interface is not enough to guarantee anonymity. A production implementation must examine authentication, device and network metadata, logs, analytics, attachment metadata, administrator access, retention, deletion, encryption, and breach response as one system.

Before real-world use, the reporting workflow and all safety copy require review by qualified safeguarding, privacy, security, and legal professionals. Sensitive reports and evidence must never be sent to a development database with permissive rules.

## Repository map

~~~text
TihiHeroj/
├── Models/               report and form option models
├── Scenes/               onboarding, home, and reporting screens
├── SliderView/           onboarding content
├── Suporting/            tags and embedded web content
├── Utilities/            formatting helpers
├── *.imageset/           original interface assets
└── *.lproj/              localized strings
~~~

## Credits

Created by Djordje Mitrovic as part of the SwiftyLabs course collaboration with the City of Vranje and KZM Vranje.
