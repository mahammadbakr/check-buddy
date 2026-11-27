import RxCocoa
import RxSwift
import UIKit

final class OnboardingViewController: UIViewController {
    private let viewModel: OnboardingViewModel
    private let scrollView = UIScrollView()
    private let pageControl = UIPageControl()
    private let nextButton = UIButton(configuration: .filled())
    private let skipButton = UIButton(configuration: .plain())
    private let disposeBag = DisposeBag()

    init(viewModel: OnboardingViewModel) {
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
        let pageChanged = scrollView.rx.didEndDecelerating
            .map { [scrollView] in Int(scrollView.contentOffset.x / scrollView.bounds.width) }

        let output = viewModel.transform(.init(
            pageChanged: pageChanged,
            nextTap: nextButton.rx.tap.asObservable(),
            skipTap: skipButton.rx.tap.asObservable()
        ))

        output.currentPage
            .drive(onNext: { [weak self] in self?.show(page: $0) })
            .disposed(by: disposeBag)

        output.buttonTitle
            .drive(onNext: { [nextButton] in nextButton.configuration?.title = $0 })
            .disposed(by: disposeBag)

        output.isSkipHidden
            .drive(skipButton.rx.isHidden)
            .disposed(by: disposeBag)
    }

    private func show(page index: Int) {
        let color = viewModel.pages[index].color
        pageControl.currentPage = index
        pageControl.currentPageIndicatorTintColor = color
        nextButton.configuration?.baseBackgroundColor = color
        scrollView.setContentOffset(CGPoint(x: CGFloat(index) * scrollView.bounds.width, y: 0), animated: true)
    }

    private func setupViews() {
        view.backgroundColor = .systemBackground

        scrollView.isPagingEnabled = true
        scrollView.showsHorizontalScrollIndicator = false

        pageControl.numberOfPages = viewModel.pages.count
        pageControl.pageIndicatorTintColor = .systemGray4
        pageControl.isUserInteractionEnabled = false

        nextButton.configuration?.cornerStyle = .capsule

        skipButton.configuration?.title = "Skip"
        skipButton.configuration?.baseForegroundColor = .secondaryLabel
    }

    private func layout() {
        let pages = UIStackView(arrangedSubviews: viewModel.pages.map { OnboardingPageView(page: $0) })
        pages.distribution = .fillEqually

        [scrollView, skipButton, pageControl, nextButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }
        pages.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(pages)

        let safeArea = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            skipButton.topAnchor.constraint(equalTo: safeArea.topAnchor),
            skipButton.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -12),

            scrollView.topAnchor.constraint(equalTo: skipButton.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: pageControl.topAnchor, constant: -16),

            pages.topAnchor.constraint(equalTo: scrollView.topAnchor),
            pages.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            pages.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            pages.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            pages.heightAnchor.constraint(equalTo: scrollView.heightAnchor),
            pages.widthAnchor.constraint(equalTo: scrollView.widthAnchor, multiplier: CGFloat(viewModel.pages.count)),

            pageControl.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            pageControl.bottomAnchor.constraint(equalTo: nextButton.topAnchor, constant: -16),

            nextButton.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 24),
            nextButton.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -24),
            nextButton.bottomAnchor.constraint(equalTo: safeArea.bottomAnchor, constant: -16),
            nextButton.heightAnchor.constraint(equalToConstant: 54),
        ])
    }
}
