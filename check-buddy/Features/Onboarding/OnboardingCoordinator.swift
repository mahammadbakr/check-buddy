import RxSwift
import UIKit

protocol OnboardingCoordinatorDelegate: AnyObject {
    func onboardingDidFinish()
}

final class OnboardingCoordinator: Coordinator {
    weak var delegate: OnboardingCoordinatorDelegate?
    private let window: UIWindow
    private let service: OnboardingServicing
    private let disposeBag = DisposeBag()

    init(window: UIWindow, service: OnboardingServicing) {
        self.window = window
        self.service = service
    }

    func start() {
        let viewModel = OnboardingViewModel(service: service)

        viewModel.didFinish
            .subscribe(onNext: { [weak self] in self?.delegate?.onboardingDidFinish() })
            .disposed(by: disposeBag)

        window.setRoot(OnboardingViewController(viewModel: viewModel))
    }
}
