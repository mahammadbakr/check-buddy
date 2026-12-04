import Foundation
import RxCocoa
import RxSwift

final class VehicleDetailsViewModel: ViewModelType {
    struct Input {
        let load: Observable<Void>
        let reportSelected: Observable<ReportLink>
    }

    struct Output {
        let title: Driver<String>
        let details: Driver<[VehicleDetail]>
        let isLoading: Driver<Bool>
        let errorMessage: Driver<String?>
    }

    let reportLinks: [ReportLink]
    var didRequestReport: Observable<URL> { reportRelay.asObservable() }

    private let vin: VIN
    private let service: VehicleServicing
    private let reportRelay = PublishRelay<URL>()
    private let disposeBag = DisposeBag()

    init(vin: VIN, service: VehicleServicing) {
        self.vin = vin
        self.service = service
        reportLinks = ReportLink.all(for: vin)
    }

    func transform(_ input: Input) -> Output {
        input.reportSelected
            .map(\.url)
            .bind(to: reportRelay)
            .disposed(by: disposeBag)

        let result = input.load
            .flatMapLatest { [service, vin] in
                service.vehicle(for: vin)
                    .map { Result<Vehicle, Error>.success($0) }
                    .catch { .just(.failure($0)) }
            }
            .share(replay: 1)

        let vehicle = result.compactMap { try? $0.get() }

        let errorMessage = result.map { result -> String? in
            guard case .failure(let error) = result else { return nil }
            return error.localizedDescription
        }

        return Output(
            title: vehicle.map(\.title).startWith(vin.value).asDriver(onErrorJustReturn: vin.value),
            details: vehicle.map(\.details).asDriver(onErrorJustReturn: []),
            isLoading: Observable.merge(input.load.map { true }, result.map { _ in false })
                .asDriver(onErrorJustReturn: false),
            errorMessage: Observable.merge(input.load.map { nil }, errorMessage)
                .asDriver(onErrorJustReturn: nil)
        )
    }
}
