import Foundation
import RxRelay
import RxSwift
import UIKit

enum AppLanguage: String, CaseIterable {
    case english = "en"
    case arabic = "ar"
    case kurdish = "ckb"

    var name: String {
        switch self {
        case .english: "English"
        case .arabic: "العربية"
        case .kurdish: "کوردی"
        }
    }

    var direction: UISemanticContentAttribute {
        self == .english ? .forceLeftToRight : .forceRightToLeft
    }

    var bundle: Bundle {
        Bundle.main.path(forResource: rawValue, ofType: "lproj").flatMap(Bundle.init(path:)) ?? .main
    }
}

protocol LanguageServicing {
    var language: Observable<AppLanguage> { get }
    func set(_ language: AppLanguage)
}

final class LanguageService: LanguageServicing {
    private let defaults: UserDefaults
    private let key = "settings.language"
    private let relay: BehaviorRelay<AppLanguage>

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        let saved = defaults.string(forKey: key).flatMap(AppLanguage.init)
        let system = Bundle.main.preferredLocalizations.first.flatMap(AppLanguage.init)
        relay = BehaviorRelay(value: saved ?? system ?? .english)
    }

    var language: Observable<AppLanguage> {
        relay.asObservable()
    }

    func set(_ language: AppLanguage) {
        defaults.set(language.rawValue, forKey: key)
        defaults.set([language.rawValue], forKey: "AppleLanguages")
        relay.accept(language)
    }
}
