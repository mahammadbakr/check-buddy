import UIKit

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?
    private var coordinator: AppCoordinator?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else { return }

        let window = UIWindow(windowScene: windowScene)
        let onboardingService = OnboardingService()
        let launchStrategy: LaunchStrategy = ProcessInfo.processInfo.arguments.contains("-alwaysShowOnboarding")
            ? AlwaysShowOnboarding()
            : ShowOnboardingOnce(service: onboardingService)

        coordinator = AppCoordinator(
            window: window,
            launchStrategy: launchStrategy,
            onboardingService: onboardingService,
            vehicleService: VehicleService(),
            appearanceService: AppearanceService(),
            languageService: LanguageService()
        )
        coordinator?.start()
        self.window = window
    }
}
