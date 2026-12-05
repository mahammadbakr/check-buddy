import UIKit

final class TermsViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        title = L10n.Settings.terms
        navigationItem.largeTitleDisplayMode = .never
        view.backgroundColor = .systemBackground

        let textView = UITextView()
        textView.text = L10n.Settings.termsBody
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
