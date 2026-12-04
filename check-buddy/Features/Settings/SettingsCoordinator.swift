import RxSwift
import UIKit

final class SettingsCoordinator: Coordinator {
    static let supportEmail = "support@example.com"

    private let navigationController: UINavigationController
    private let appearanceService: AppearanceServicing
    private let disposeBag = DisposeBag()

    init(navigationController: UINavigationController, appearanceService: AppearanceServicing) {
        self.navigationController = navigationController
        self.appearanceService = appearanceService
    }

    func start() {
        let viewModel = SettingsViewModel(appearanceService: appearanceService)

        viewModel.route
            .subscribe(onNext: { [weak self] route in
                switch route {
                case .terms: self?.showTerms()
                case .support: self?.showSupport()
                }
            })
            .disposed(by: disposeBag)

        navigationController.pushViewController(SettingsViewController(viewModel: viewModel), animated: true)
    }

    private func showTerms() {
        navigationController.pushViewController(TermsViewController(), animated: true)
    }

    private func showSupport() {
        guard let url = URL(string: "mailto:\(Self.supportEmail)?subject=CheckBuddy%20Support") else { return }

        UIApplication.shared.open(url) { [weak self] opened in
            guard !opened else { return }
            let alert = UIAlertController(
                title: "Contact Support",
                message: "Email us at \(Self.supportEmail)",
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: "Copy Email", style: .default) { _ in
                UIPasteboard.general.string = Self.supportEmail
            })
            alert.addAction(UIAlertAction(title: "OK", style: .cancel))
            self?.navigationController.present(alert, animated: true)
        }
    }
}
