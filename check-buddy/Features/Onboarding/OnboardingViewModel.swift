import Foundation
import RxCocoa
import RxSwift

final class OnboardingViewModel: ViewModelType {
    struct Input {
        let pageChanged: Observable<Int>
        let nextTap: Observable<Void>
        let skipTap: Observable<Void>
    }

    struct Output {
        let currentPage: Driver<Int>
        let buttonTitle: Driver<String>
        let isSkipHidden: Driver<Bool>
    }

    let pages: [OnboardingPage]
    var didFinish: Observable<Void> { finishRelay.asObservable() }

    private let service: OnboardingServicing
    private let finishRelay = PublishRelay<Void>()
    private let disposeBag = DisposeBag()

    init(service: OnboardingServicing) {
        self.service = service
        pages = service.pages
    }

    func transform(_ input: Input) -> Output {
        let lastIndex = pages.count - 1
        let currentPage = BehaviorRelay(value: 0)

        input.pageChanged
            .filter { [pages] in pages.indices.contains($0) }
            .bind(to: currentPage)
            .disposed(by: disposeBag)

        let nextTap = input.nextTap
            .withLatestFrom(currentPage)
            .share()

        nextTap
            .filter { $0 < lastIndex }
            .map { $0 + 1 }
            .bind(to: currentPage)
            .disposed(by: disposeBag)

        Observable.merge(nextTap.filter { $0 == lastIndex }.map { _ in }, input.skipTap)
            .take(1)
            .do(onNext: { [service] in service.complete() })
            .bind(to: finishRelay)
            .disposed(by: disposeBag)

        let isLastPage = currentPage.map { $0 == lastIndex }.asDriver(onErrorJustReturn: false)

        return Output(
            currentPage: currentPage.asDriver(),
            buttonTitle: isLastPage.map { $0 ? L10n.Onboarding.getStarted : L10n.Onboarding.next },
            isSkipHidden: isLastPage
        )
    }
}
