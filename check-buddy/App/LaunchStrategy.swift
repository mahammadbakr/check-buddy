enum AppRoute {
    case onboarding
    case home
}

protocol LaunchStrategy {
    func initialRoute() -> AppRoute
}

struct ShowOnboardingOnce: LaunchStrategy {
    let service: OnboardingServicing

    func initialRoute() -> AppRoute {
        service.isCompleted ? .home : .onboarding
    }
}

struct AlwaysShowOnboarding: LaunchStrategy {
    func initialRoute() -> AppRoute {
        .onboarding
    }
}
