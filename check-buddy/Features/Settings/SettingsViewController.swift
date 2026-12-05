import RxCocoa
import RxSwift
import UIKit

final class SettingsViewController: UIViewController {
    private let viewModel: SettingsViewModel
    private let tableView = UITableView(frame: .zero, style: .insetGrouped)
    private var selectedAppearance = Appearance.system
    private let disposeBag = DisposeBag()

    init(viewModel: SettingsViewModel) {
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
        title = L10n.Settings.title
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tableView.dataSource = self
        bind()
    }

    private func bind() {
        let rowSelected = tableView.rx.itemSelected
            .do(onNext: { [tableView] in tableView.deselectRow(at: $0, animated: true) })
            .map { [viewModel] in viewModel.sections[$0.section].rows[$0.row] }

        let output = viewModel.transform(.init(rowSelected: rowSelected))

        output.appearance
            .drive(onNext: { [weak self] appearance in
                self?.selectedAppearance = appearance
                self?.tableView.reloadSections([0], with: .none)
            })
            .disposed(by: disposeBag)
    }
}

extension SettingsViewController: UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        viewModel.sections.count
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.sections[section].rows.count
    }

    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        viewModel.sections[section].title
    }

    func tableView(_ tableView: UITableView, titleForFooterInSection section: Int) -> String? {
        section == viewModel.sections.count - 1 ? viewModel.version : nil
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let row = viewModel.sections[indexPath.section].rows[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)

        var content = cell.defaultContentConfiguration()
        content.text = row.title
        content.image = row.icon.image
        cell.contentConfiguration = content

        switch row {
        case .appearance(let appearance):
            cell.accessoryType = appearance == selectedAppearance ? .checkmark : .none
        case .language, .terms, .support:
            cell.accessoryType = .disclosureIndicator
        }
        return cell
    }
}
