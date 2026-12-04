import RxCocoa
import RxSwift

final class HomeViewModel: ViewModelType {
    struct Input {
        let vinText: Observable<String>
        let checkTap: Observable<Void>
        let settingsTap: Observable<Void>
    }

    struct Output {
        let vinText: Driver<String>
        let counter: Driver<String>
        let isCheckEnabled: Driver<Bool>
    }

    var didRequestCheck: Observable<VIN> { checkRelay.asObservable() }
    var didRequestSettings: Observable<Void> { settingsRelay.asObservable() }

    private let checkRelay = PublishRelay<VIN>()
    private let settingsRelay = PublishRelay<Void>()
    private let disposeBag = DisposeBag()

    func transform(_ input: Input) -> Output {
        let vinText = input.vinText
            .map { String($0.uppercased().filter { $0.isLetter || $0.isNumber }.prefix(VIN.length)) }
            .share(replay: 1)

        let vin = vinText
            .map { VIN($0) }
            .share(replay: 1)

        input.checkTap
            .withLatestFrom(vin)
            .compactMap { $0 }
            .bind(to: checkRelay)
            .disposed(by: disposeBag)

        input.settingsTap
            .bind(to: settingsRelay)
            .disposed(by: disposeBag)

        return Output(
            vinText: vinText.asDriver(onErrorJustReturn: ""),
            counter: vinText.map { "\($0.count)/\(VIN.length)" }.asDriver(onErrorJustReturn: ""),
            isCheckEnabled: vin.map { $0 != nil }.asDriver(onErrorJustReturn: false)
        )
    }
}
