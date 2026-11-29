import AppKit
import SwiftUI

/// Window look. Classic Dark is the default; Midnight Electric is a translucent deep purple
/// with a violet glow edge and lavender accents.
enum AppTheme: String, CaseIterable {
    case classic
    case midnightElectric

    static let storageKey = "MungTools.theme"
    @MainActor static var current: AppTheme { AppPreferences.shared.theme }

    var displayName: String {
        switch self {
        case .classic: tr("Classic Dark", "经典深色")
        case .midnightElectric: tr("Midnight Electric", "深夜电紫")
        }
    }

    var isTranslucent: Bool { self == .midnightElectric }
}

extension Notification.Name {
    static let mungToolsThemeDidChange = Notification.Name("MungToolsThemeDidChange")
}

/// The blurred desktop behind a translucent window.
struct BehindWindowBlur: NSViewRepresentable {
    func makeNSView(context: Context) -> NSVisualEffectView {
        let view = NSVisualEffectView()
        view.material = .hudWindow
        view.blendingMode = .behindWindow
        view.state = .active
        return view
    }

    func updateNSView(_ nsView: NSVisualEffectView, context: Context) {}
}
