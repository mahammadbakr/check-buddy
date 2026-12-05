import RxCocoa
import RxSwift

final class LanguageViewModel: ViewModelType {
    struct Input {
        let languageSelected: Observable<AppLanguage>
    }

    struct Output {
        let languages: Driver<[(language: AppLanguage, isSelected: Bool)]>
    }

    private let service: LanguageServicing
    private let disposeBag = DisposeBag()

    init(service: LanguageServicing) {
        self.service = service
    }

    func transform(_ input: Input) -> Output {
        input.languageSelected
            .subscribe(onNext: { [service] in service.set($0) })
            .disposed(by: disposeBag)

        let languages = service.language
            .map { current in AppLanguage.allCases.map { (language: $0, isSelected: $0 == current) } }
            .asDriver(onErrorJustReturn: [])

        return Output(languages: languages)
    }
}
