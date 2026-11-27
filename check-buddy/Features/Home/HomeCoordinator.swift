import UIKit

final class HomeCoordinator: Coordinator {
    private let window: UIWindow

    init(window: UIWindow) {
        self.window = window
    }

    func start() {
        window.setRoot(UINavigationController(rootViewController: HomeViewController()))
    }
}
