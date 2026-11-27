import Foundation

protocol OnboardingServicing {
    var pages: [OnboardingPage] { get }
    var isCompleted: Bool { get }
    func complete()
}

final class OnboardingService: OnboardingServicing {
    private let defaults: UserDefaults
    private let key = "onboarding.completed"

    let pages = OnboardingPage.all

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    var isCompleted: Bool {
        defaults.bool(forKey: key)
    }

    func complete() {
        defaults.set(true, forKey: key)
    }
}
