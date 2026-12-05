import RxCocoa
import RxSwift
import UIKit

final class HomeViewController: UIViewController {
    private let viewModel: HomeViewModel
    private let vinField = UITextField()
    private let counterLabel = UILabel()
    private let checkButton = UIButton(configuration: .filled())
    private let settingsButton = UIBarButtonItem(image: Icon.settings.image)
    private let disposeBag = DisposeBag()

    init(viewModel: HomeViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        layout()
        bind()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        vinField.textAlignment = vinField.effectiveUserInterfaceLayoutDirection == .rightToLeft ? .right : .left
    }

    private func bind() {
        let checkTap = Observable.merge(
            checkButton.rx.tap.asObservable(),
            vinField.rx.controlEvent(.editingDidEndOnExit).asObservable()
        )

        let output = viewModel.transform(.init(
            vinText: vinField.rx.text.orEmpty.asObservable(),
            checkTap: checkTap,
            settingsTap: settingsButton.rx.tap.asObservable()
        ))

        output.vinText
            .drive(vinField.rx.text)
            .disposed(by: disposeBag)

        output.counter
            .drive(counterLabel.rx.text)
            .disposed(by: disposeBag)

        output.isCheckEnabled
            .drive(checkButton.rx.isEnabled)
            .disposed(by: disposeBag)
    }

    private func setupViews() {
        title = "CheckBuddy"
        navigationItem.rightBarButtonItem = settingsButton
        settingsButton.accessibilityLabel = L10n.Settings.title
        view.backgroundColor = .systemBackground

        vinField.font = .monospacedSystemFont(ofSize: 20, weight: .medium)
        vinField.attributedPlaceholder = NSAttributedString(
            string: L10n.Home.vinPlaceholder,
            attributes: [.font: UIFont.systemFont(ofSize: 20)]
        )
        vinField.borderStyle = .roundedRect
        vinField.autocapitalizationType = .allCharacters
        vinField.autocorrectionType = .no
        vinField.spellCheckingType = .no
        vinField.returnKeyType = .go
        vinField.clearButtonMode = .whileEditing

        counterLabel.font = .preferredFont(forTextStyle: .footnote)
        counterLabel.textColor = .secondaryLabel
        counterLabel.textAlignment = .right

        checkButton.configuration?.title = L10n.Home.checkVin
        checkButton.configuration?.cornerStyle = .capsule
        checkButton.configuration?.baseBackgroundColor = Theme.blue
    }

    private func layout() {
        let imageView = UIImageView(image: .onboardingEnterVin)
        imageView.contentMode = .scaleAspectFit

        let titleLabel = UILabel()
        titleLabel.text = L10n.Home.enterVinTitle
        titleLabel.font = .systemFont(ofSize: 24, weight: .bold)

        let messageLabel = UILabel()
        messageLabel.text = L10n.Home.enterVinMessage
        messageLabel.textColor = .secondaryLabel
        messageLabel.numberOfLines = 0

        let stack = UIStackView(arrangedSubviews: [imageView, titleLabel, messageLabel, vinField, counterLabel, checkButton])
        stack.axis = .vertical
        stack.spacing = 8
        stack.setCustomSpacing(24, after: imageView)
        stack.setCustomSpacing(20, after: messageLabel)
        stack.setCustomSpacing(24, after: counterLabel)
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        let safeArea = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 16),
            stack.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -24),
            imageView.heightAnchor.constraint(equalToConstant: 180),
            vinField.heightAnchor.constraint(equalToConstant: 56),
            checkButton.heightAnchor.constraint(equalToConstant: 54),
        ])
    }
}
