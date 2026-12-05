import Foundation
import RxSwift
import Testing
@testable import check_buddy

struct LanguageTests {
    @Test func savesChosenLanguage() {
        let defaults = UserDefaults(suiteName: UUID().uuidString)!
        LanguageService(defaults: defaults).set(.kurdish)

        var current: AppLanguage?
        _ = LanguageService(defaults: defaults).language.subscribe(onNext: { current = $0 })

        #expect(current == .kurdish)
    }

    @Test func translatesTextForChosenLanguage() {
        defer { L10n.bundle = .main }

        L10n.bundle = AppLanguage.arabic.bundle
        #expect(L10n.Onboarding.next == "التالي")

        L10n.bundle = AppLanguage.kurdish.bundle
        #expect(L10n.Onboarding.next == "دواتر")
    }
}
