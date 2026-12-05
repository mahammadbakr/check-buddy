import Foundation
import RxCocoa
import RxSwift
import Testing
@testable import check_buddy

struct AppearanceServiceTests {
    @Test func defaultsToSystemAndSavesChoice() {
        let defaults = UserDefaults(suiteName: UUID().uuidString)!
        var current: Appearance?
        let disposable = AppearanceService(defaults: defaults).appearance.subscribe(onNext: { current = $0 })
        #expect(current == .system)

        AppearanceService(defaults: defaults).set(.dark)

        let reloaded = AppearanceService(defaults: defaults)
        _ = reloaded.appearance.subscribe(onNext: { current = $0 })
        #expect(current == .dark)
        disposable.dispose()
    }
}

final class SettingsViewModelTests {
    let appearanceService = AppearanceService(defaults: UserDefaults(suiteName: UUID().uuidString)!)
    let rowSelected = PublishSubject<SettingsRow>()
    let disposeBag = DisposeBag()
    let viewModel: SettingsViewModel

    var appearance: Appearance?
    var route: SettingsRoute?

    init() {
        viewModel = SettingsViewModel(appearanceService: appearanceService)
        viewModel.transform(.init(rowSelected: rowSelected)).appearance
            .drive(onNext: { self.appearance = $0 })
            .disposed(by: disposeBag)
        viewModel.route.subscribe(onNext: { self.route = $0 }).disposed(by: disposeBag)
    }

    @Test func selectingAppearanceUpdatesIt() {
        #expect(appearance == .system)

        rowSelected.onNext(.appearance(.light))

        #expect(appearance == .light)
        #expect(route == nil)
    }

    @Test func selectingLanguageOpensLanguageSettings() {
        rowSelected.onNext(.language)
        #expect(route == .language)
    }

    @Test func selectingTermsAndSupportRoutes() {
        rowSelected.onNext(.terms)
        #expect(route == .terms)

        rowSelected.onNext(.support)
        #expect(route == .support)
    }
}
