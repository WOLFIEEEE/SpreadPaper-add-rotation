import SwiftUI

enum AppearanceMode: String, CaseIterable, Identifiable {
    case system = "System"
    case light = "Light"
    case dark = "Dark"

    var id: String { rawValue }
}

enum RotationInterval: Double, CaseIterable, Identifiable {
    case fiveMinutes = 300
    case fifteenMinutes = 900
    case thirtyMinutes = 1800
    case oneHour = 3600
    case twoHours = 7200

    var id: Double { rawValue }

    var label: String {
        switch self {
        case .fiveMinutes: return "5 Minutes"
        case .fifteenMinutes: return "15 Minutes"
        case .thirtyMinutes: return "30 Minutes"
        case .oneHour: return "1 Hour"
        case .twoHours: return "2 Hours"
        }
    }
}

@Observable
class AppSettings {
    static let shared = AppSettings()

    var appearanceMode: AppearanceMode {
        didSet {
            UserDefaults.standard.set(appearanceMode.rawValue, forKey: "appearanceMode")
        }
    }

    var autoRotateEnabled: Bool {
        didSet {
            UserDefaults.standard.set(autoRotateEnabled, forKey: "autoRotateEnabled")
        }
    }

    var autoRotateInterval: RotationInterval {
        didSet {
            UserDefaults.standard.set(autoRotateInterval.rawValue, forKey: "autoRotateInterval")
        }
    }

    var colorScheme: ColorScheme? {
        switch appearanceMode {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }

    init() {
        let raw = UserDefaults.standard.string(forKey: "appearanceMode") ?? AppearanceMode.system.rawValue
        self.appearanceMode = AppearanceMode(rawValue: raw) ?? .system
        self.autoRotateEnabled = UserDefaults.standard.bool(forKey: "autoRotateEnabled")
        let intervalRaw = UserDefaults.standard.double(forKey: "autoRotateInterval")
        self.autoRotateInterval = RotationInterval(rawValue: intervalRaw) ?? .thirtyMinutes
    }
}
