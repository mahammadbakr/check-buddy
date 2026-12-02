import UIKit

final class AppCoordinator: Coordinator {
    private let window: UIWindow
    private let launchStrategy: LaunchStrategy
    private let onboardingService: OnboardingServicing
    private let vehicleService: VehicleServicing
    private(set) var child: Coordinator?

    init(
        window: UIWindow,
        launchStrategy: LaunchStrategy,
        onboardingService: OnboardingServicing,
        vehicleService: VehicleServicing
    ) {
        self.window = window
        self.launchStrategy = launchStrategy
        self.onboardingService = onboardingService
        self.vehicleService = vehicleService
    }

    func start() {
        switch launchStrategy.initialRoute() {
        case .onboarding:
            let onboarding = OnboardingCoordinator(window: window, service: onboardingService)
            onboarding.delegate = self
            show(onboarding)
        case .home:
            showHome()
        }
    }

    private func showHome() {
        show(HomeCoordinator(window: window, vehicleService: vehicleService))
    }

    private func show(_ coordinator: Coordinator) {
        child = coordinator
        coordinator.start()
    }
}

extension AppCoordinator: OnboardingCoordinatorDelegate {
    func onboardingDidFinish() {
        showHome()
    }
}
