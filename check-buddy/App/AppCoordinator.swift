import RxSwift
import UIKit

final class AppCoordinator: Coordinator {
    private let window: UIWindow
    private let launchStrategy: LaunchStrategy
    private let onboardingService: OnboardingServicing
    private let vehicleService: VehicleServicing
    private let appearanceService: AppearanceServicing
    private let disposeBag = DisposeBag()
    private(set) var child: Coordinator?

    init(
        window: UIWindow,
        launchStrategy: LaunchStrategy,
        onboardingService: OnboardingServicing,
        vehicleService: VehicleServicing,
        appearanceService: AppearanceServicing
    ) {
        self.window = window
        self.launchStrategy = launchStrategy
        self.onboardingService = onboardingService
        self.vehicleService = vehicleService
        self.appearanceService = appearanceService
    }

    func start() {
        bindAppearance()

        switch launchStrategy.initialRoute() {
        case .onboarding:
            let onboarding = OnboardingCoordinator(window: window, service: onboardingService)
            onboarding.delegate = self
            show(onboarding)
        case .home:
            showHome()
        }
    }

    private func bindAppearance() {
        appearanceService.appearance
            .subscribe(onNext: { [window] appearance in
                UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve) {
                    window.overrideUserInterfaceStyle = appearance.style
                }
            })
            .disposed(by: disposeBag)
    }

    private func showHome() {
        show(HomeCoordinator(window: window, vehicleService: vehicleService, appearanceService: appearanceService))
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
