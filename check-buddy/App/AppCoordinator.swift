import UIKit

final class AppCoordinator: Coordinator {
    private let window: UIWindow
    private let launchStrategy: LaunchStrategy
    private let onboardingService: OnboardingServicing
    private(set) var child: Coordinator?

    init(window: UIWindow, launchStrategy: LaunchStrategy, onboardingService: OnboardingServicing) {
        self.window = window
        self.launchStrategy = launchStrategy
        self.onboardingService = onboardingService
    }

    func start() {
        switch launchStrategy.initialRoute() {
        case .onboarding:
            let onboarding = OnboardingCoordinator(window: window, service: onboardingService)
            onboarding.delegate = self
            show(onboarding)
        case .home:
            show(HomeCoordinator(window: window))
        }
    }

    private func show(_ coordinator: Coordinator) {
        child = coordinator
        coordinator.start()
    }
}

extension AppCoordinator: OnboardingCoordinatorDelegate {
    func onboardingDidFinish() {
        show(HomeCoordinator(window: window))
    }
}
