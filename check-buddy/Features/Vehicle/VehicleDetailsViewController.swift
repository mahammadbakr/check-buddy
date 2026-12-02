import RxCocoa
import RxSwift
import UIKit

final class VehicleDetailsViewController: UIViewController {
    private let viewModel: VehicleDetailsViewModel
    private let tableView = UITableView(frame: .zero, style: .insetGrouped)
    private let loadingView = UIActivityIndicatorView(style: .large)
    private let errorLabel = UILabel()
    private let retryButton = UIButton(configuration: .tinted())
    private let errorStack = UIStackView()
    private let disposeBag = DisposeBag()

    init(viewModel: VehicleDetailsViewModel) {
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

    private func bind() {
        let load = Observable.merge(.just(()), retryButton.rx.tap.asObservable())
        let output = viewModel.transform(.init(load: load))

        output.title
            .drive(rx.title)
            .disposed(by: disposeBag)

        output.details
            .drive(tableView.rx.items(cellIdentifier: "cell")) { _, detail, cell in
                var content = UIListContentConfiguration.valueCell()
                content.text = detail.title
                content.secondaryText = detail.value
                cell.contentConfiguration = content
                cell.selectionStyle = .none
            }
            .disposed(by: disposeBag)

        output.isLoading
            .drive(loadingView.rx.isAnimating)
            .disposed(by: disposeBag)

        output.errorMessage
            .drive(errorLabel.rx.text)
            .disposed(by: disposeBag)

        output.errorMessage
            .map { $0 == nil }
            .drive(errorStack.rx.isHidden)
            .disposed(by: disposeBag)
    }

    private func setupViews() {
        view.backgroundColor = .systemGroupedBackground
        navigationItem.largeTitleDisplayMode = .always

        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        loadingView.hidesWhenStopped = true

        errorLabel.textColor = .secondaryLabel
        errorLabel.textAlignment = .center
        errorLabel.numberOfLines = 0

        retryButton.configuration?.title = "Try Again"
        retryButton.configuration?.cornerStyle = .capsule

        errorStack.axis = .vertical
        errorStack.spacing = 16
        errorStack.alignment = .center
        errorStack.addArrangedSubview(errorLabel)
        errorStack.addArrangedSubview(retryButton)
    }

    private func layout() {
        [tableView, loadingView, errorStack].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            loadingView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loadingView.centerYAnchor.constraint(equalTo: view.centerYAnchor),

            errorStack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            errorStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            errorStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),
        ])
    }
}
