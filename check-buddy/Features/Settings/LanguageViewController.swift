import RxCocoa
import RxSwift
import UIKit

final class LanguageViewController: UIViewController {
    private let viewModel: LanguageViewModel
    private let tableView = UITableView(frame: .zero, style: .insetGrouped)
    private let disposeBag = DisposeBag()

    init(viewModel: LanguageViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func loadView() {
        view = tableView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = L10n.Settings.language
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")

        let languageSelected = tableView.rx.modelSelected((language: AppLanguage, isSelected: Bool).self)
            .map(\.language)

        viewModel.transform(.init(languageSelected: languageSelected)).languages
            .drive(tableView.rx.items(cellIdentifier: "cell")) { _, item, cell in
                var content = cell.defaultContentConfiguration()
                content.text = item.language.name
                cell.contentConfiguration = content
                cell.accessoryType = item.isSelected ? .checkmark : .none
            }
            .disposed(by: disposeBag)
    }
}
