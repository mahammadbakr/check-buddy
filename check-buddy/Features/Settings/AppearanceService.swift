import Foundation
import RxRelay
import RxSwift
import UIKit

enum Appearance: Int, CaseIterable {
    case system
    case light
    case dark

    var title: String {
        switch self {
        case .system: L10n.Settings.appearanceSystem
        case .light: L10n.Settings.appearanceLight
        case .dark: L10n.Settings.appearanceDark
        }
    }

    var icon: Icon {
        switch self {
        case .system: .appearanceSystem
        case .light: .appearanceLight
        case .dark: .appearanceDark
        }
    }

    var style: UIUserInterfaceStyle {
        switch self {
        case .system: .unspecified
        case .light: .light
        case .dark: .dark
        }
    }
}

protocol AppearanceServicing {
    var appearance: Observable<Appearance> { get }
    func set(_ appearance: Appearance)
}

final class AppearanceService: AppearanceServicing {
    private let defaults: UserDefaults
    private let key = "settings.appearance"
    private let relay: BehaviorRelay<Appearance>

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        relay = BehaviorRelay(value: Appearance(rawValue: defaults.integer(forKey: key)) ?? .system)
    }

    var appearance: Observable<Appearance> {
        relay.asObservable()
    }

    func set(_ appearance: Appearance) {
        defaults.set(appearance.rawValue, forKey: key)
        relay.accept(appearance)
    }
}
