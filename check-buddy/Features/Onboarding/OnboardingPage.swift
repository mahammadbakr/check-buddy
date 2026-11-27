import UIKit

struct OnboardingPage {
    let image: UIImage
    let title: String
    let message: String
    let color: UIColor
}

extension OnboardingPage {
    static let all = [
        OnboardingPage(
            image: .onboardingWelcome,
            title: "Meet CheckBuddy",
            message: "Your friendly sidekick for knowing any car inside out — before you buy, sell, or drive.",
            color: Theme.blue
        ),
        OnboardingPage(
            image: .onboardingEnterVin,
            title: "Enter the VIN",
            message: "Type the 17-character VIN. You'll find it on the dashboard or the driver's door frame.",
            color: Theme.amber
        ),
        OnboardingPage(
            image: .onboardingReport,
            title: "See every detail",
            message: "Make, model, engine, specs and more — all in one clean, easy-to-read report.",
            color: Theme.green
        ),
    ]
}
