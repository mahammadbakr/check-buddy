import RxSwift
import UIKit

final class SettingsCoordinator: Coordinator {
    static let supportEmail = "support@example.com"

    private let navigationController: UINavigationController
    private let appearanceService: AppearanceServicing
    private let languageService: LanguageServicing
    private let disposeBag = DisposeBag()

    init(
        navigationController: UINavigationController,
        appearanceService: AppearanceServicing,
        languageService: LanguageServicing
    ) {
        self.navigationController = navigationController
        self.appearanceService = appearanceService
        self.languageService = languageService
    }

    func start() {
        let viewModel = SettingsViewModel(appearanceService: appearanceService)

        viewModel.route
            .subscribe(onNext: { [weak self] route in
                switch route {
                case .language: self?.showLanguage()
                case .terms: self?.showTerms()
                case .support: self?.showSupport()
                }
            })
            .disposed(by: disposeBag)

        navigationController.pushViewController(SettingsViewController(viewModel: viewModel), animated: true)
    }

    private func showLanguage() {
        let viewModel = LanguageViewModel(service: languageService)
        navigationController.pushViewController(LanguageViewController(viewModel: viewModel), animated: true)
    }

    private func showTerms() {
        navigationController.pushViewController(TermsViewController(), animated: true)
    }

    private func showSupport() {
        guard let url = URL(string: "mailto:\(Self.supportEmail)?subject=CheckBuddy%20Support") else { return }

        UIApplication.shared.open(url) { [weak self] opened in
            guard !opened else { return }
            let alert = UIAlertController(
                title: L10n.Settings.supportAlertTitle,
                message: L10n.Settings.supportAlertMessage(Self.supportEmail),
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: L10n.Settings.copyEmail, style: .default) { _ in
                UIPasteboard.general.string = Self.supportEmail
            })
            alert.addAction(UIAlertAction(title: L10n.Common.ok, style: .cancel))
            self?.navigationController.present(alert, animated: true)
        }
    }
}
