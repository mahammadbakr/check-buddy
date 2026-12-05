import RxSwift
import UIKit

final class HomeCoordinator: Coordinator {
    private let window: UIWindow
    private let vehicleService: VehicleServicing
    private let appearanceService: AppearanceServicing
    private let languageService: LanguageServicing
    private var settingsCoordinator: Coordinator?
    private let navigationController = UINavigationController()
    private let disposeBag = DisposeBag()

    init(
        window: UIWindow,
        vehicleService: VehicleServicing,
        appearanceService: AppearanceServicing,
        languageService: LanguageServicing
    ) {
        self.window = window
        self.vehicleService = vehicleService
        self.appearanceService = appearanceService
        self.languageService = languageService
    }

    func start() {
        let viewModel = HomeViewModel()

        viewModel.didRequestCheck
            .subscribe(onNext: { [weak self] in self?.showDetails(for: $0) })
            .disposed(by: disposeBag)

        viewModel.didRequestSettings
            .subscribe(onNext: { [weak self] in self?.showSettings() })
            .disposed(by: disposeBag)

        navigationController.navigationBar.prefersLargeTitles = true
        navigationController.viewControllers = [HomeViewController(viewModel: viewModel)]
        window.setRoot(navigationController)
    }

    private func showDetails(for vin: VIN) {
        let viewModel = VehicleDetailsViewModel(vin: vin, service: vehicleService)

        viewModel.didRequestReport
            .subscribe(onNext: { UIApplication.shared.open($0) })
            .disposed(by: disposeBag)

        navigationController.pushViewController(VehicleDetailsViewController(viewModel: viewModel), animated: true)
    }

    private func showSettings() {
        let coordinator = SettingsCoordinator(
            navigationController: navigationController,
            appearanceService: appearanceService,
            languageService: languageService
        )
        settingsCoordinator = coordinator
        coordinator.start()
    }
}
