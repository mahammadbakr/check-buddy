import RxSwift
import UIKit

final class HomeCoordinator: Coordinator {
    private let window: UIWindow
    private let vehicleService: VehicleServicing
    private let navigationController = UINavigationController()
    private let disposeBag = DisposeBag()

    init(window: UIWindow, vehicleService: VehicleServicing) {
        self.window = window
        self.vehicleService = vehicleService
    }

    func start() {
        let viewModel = HomeViewModel()

        viewModel.didRequestCheck
            .subscribe(onNext: { [weak self] in self?.showDetails(for: $0) })
            .disposed(by: disposeBag)

        navigationController.navigationBar.prefersLargeTitles = true
        navigationController.viewControllers = [HomeViewController(viewModel: viewModel)]
        window.setRoot(navigationController)
    }

    private func showDetails(for vin: VIN) {
        let viewModel = VehicleDetailsViewModel(vin: vin, service: vehicleService)
        navigationController.pushViewController(VehicleDetailsViewController(viewModel: viewModel), animated: true)
    }
}
