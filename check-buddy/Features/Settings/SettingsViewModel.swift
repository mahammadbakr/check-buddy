import Foundation
import RxCocoa
import RxSwift

enum SettingsRow: Equatable {
    case appearance(Appearance)
    case terms
    case support

    var title: String {
        switch self {
        case .appearance(let appearance): appearance.title
        case .terms: "Terms and Conditions"
        case .support: "Support"
        }
    }

    var iconName: String {
        switch self {
        case .appearance(let appearance): appearance.iconName
        case .terms: "doc.text"
        case .support: "envelope"
        }
    }
}

struct SettingsSection {
    let title: String
    let rows: [SettingsRow]
}

enum SettingsRoute {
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
        SettingsSection(title: "Appearance", rows: Appearance.allCases.map { .appearance($0) }),
        SettingsSection(title: "About", rows: [.terms, .support]),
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
        version = "Version \(shortVersion) (\(build))"
    }

    func transform(_ input: Input) -> Output {
        input.rowSelected
            .subscribe(onNext: { [appearanceService, routeRelay] row in
                switch row {
                case .appearance(let appearance): appearanceService.set(appearance)
                case .terms: routeRelay.accept(.terms)
                case .support: routeRelay.accept(.support)
                }
            })
            .disposed(by: disposeBag)

        return Output(appearance: appearanceService.appearance.asDriver(onErrorJustReturn: .system))
    }
}
