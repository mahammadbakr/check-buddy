import UIKit

final class TermsViewController: UIViewController {
    private let terms = """
    Last updated: December 2026

    1. About CheckBuddy
    CheckBuddy lets you look up basic vehicle information from a VIN. The data comes from the U.S. National Highway Traffic Safety Administration (NHTSA) vPIC database.

    2. Information only
    Results are provided "as is" for general information. We don't guarantee they are complete, accurate, or up to date, and they are not a vehicle history report. Always confirm important details with a qualified professional before buying or selling a vehicle.

    3. Your data
    The VIN you enter is sent to NHTSA to decode it. CheckBuddy does not create accounts or store your searches on a server.

    4. Acceptable use
    Don't use CheckBuddy for anything unlawful, or try to disrupt the app or the services it relies on.

    5. Changes
    We may update these terms from time to time. Continuing to use the app means you accept the latest version.

    6. Contact
    Questions? Reach us from Settings → Support.
    """

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Terms and Conditions"
        navigationItem.largeTitleDisplayMode = .never
        view.backgroundColor = .systemBackground

        let textView = UITextView()
        textView.text = terms
        textView.font = .preferredFont(forTextStyle: .body)
        textView.textColor = .label
        textView.backgroundColor = .clear
        textView.isEditable = false
        textView.textContainerInset = UIEdgeInsets(top: 16, left: 16, bottom: 32, right: 16)
        textView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(textView)

        NSLayoutConstraint.activate([
            textView.topAnchor.constraint(equalTo: view.topAnchor),
            textView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            textView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            textView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
    }
}
