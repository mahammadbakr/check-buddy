import UIKit

struct OnboardingPage {
    let image: UIImage
    let title: String
    let message: String
    let color: UIColor
}

extension OnboardingPage {
    static var all: [OnboardingPage] {
        [
            OnboardingPage(
                image: .onboardingWelcome,
                title: L10n.Onboarding.welcomeTitle,
                message: L10n.Onboarding.welcomeMessage,
                color: Theme.blue
            ),
            OnboardingPage(
                image: .onboardingEnterVin,
                title: L10n.Onboarding.enterVinTitle,
                message: L10n.Onboarding.enterVinMessage,
                color: Theme.amber
            ),
            OnboardingPage(
                image: .onboardingReport,
                title: L10n.Onboarding.reportTitle,
                message: L10n.Onboarding.reportMessage,
                color: Theme.green
            ),
        ]
    }
}
