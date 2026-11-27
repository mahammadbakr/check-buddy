import UIKit

protocol Coordinator: AnyObject {
    func start()
}

extension UIWindow {
    func setRoot(_ viewController: UIViewController) {
        let isFirstRoot = rootViewController == nil
        rootViewController = viewController
        makeKeyAndVisible()

        if !isFirstRoot {
            UIView.transition(with: self, duration: 0.3, options: .transitionCrossDissolve, animations: nil)
        }
    }
}
