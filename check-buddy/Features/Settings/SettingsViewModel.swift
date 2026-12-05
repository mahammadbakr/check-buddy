import Foundation
import RxCocoa
import RxSwift

enum SettingsRow: Equatable {
    case appearance(Appearance)
    case language
    case terms
    case support

    var title: String {
        switch self {
        case .appearance(let appearance): appearance.title
        case .language: L10n.Settings.language
        case .terms: L10n.Settings.terms
        case .support: L10n.Settings.support
        }
    }

    var icon: Icon {
        switch self {
        case .appearance(let appearance): appearance.icon
        case .language: .language
        case .terms: .terms
        case .support: .support
        }
    }
}

struct SettingsSection {
    let title: String
    let rows: [SettingsRow]
}

enum SettingsRoute {
    case language
    case terms
    case support
}

final class SettingsViewModel: ViewModelType {
    struct Input {
        let rowSelected: Observable<SettingsRow>
    }

    struct Output {
        let appearance: Driver<Appearance>
    }

    let sections = [
        SettingsSection(title: L10n.Settings.appearance, rows: Appearance.allCases.map { .appearance($0) }),
        SettingsSection(title: L10n.Settings.language, rows: [.language]),
        SettingsSection(title: L10n.Settings.about, rows: [.terms, .support]),
    ]

    let version: String
    var route: Observable<SettingsRoute> { routeRelay.asObservable() }

    private let appearanceService: AppearanceServicing
    private let routeRelay = PublishRelay<SettingsRoute>()
    private let disposeBag = DisposeBag()

    init(appearanceService: AppearanceServicing, bundle: Bundle = .main) {
        self.appearanceService = appearanceService
        let shortVersion = bundle.infoDictionary?["CFBundleShortVersionString"] as? String ?? "-"
        let build = bundle.infoDictionary?["CFBundleVersion"] as? String ?? "-"
        version = L10n.Settings.version(shortVersion, build: build)
    }

    func transform(_ input: Input) -> Output {
        input.rowSelected
            .subscribe(onNext: { [appearanceService, routeRelay] row in
                switch row {
                case .appearance(let appearance): appearanceService.set(appearance)
                case .language: routeRelay.accept(.language)
                case .terms: routeRelay.accept(.terms)
                case .support: routeRelay.accept(.support)
                }
            })
            .disposed(by: disposeBag)

        return Output(appearance: appearanceService.appearance.asDriver(onErrorJustReturn: .system))
    }
}
