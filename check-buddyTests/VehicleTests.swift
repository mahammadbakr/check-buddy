import Foundation
import RxCocoa
import RxSwift
import Testing
@testable import check_buddy

final class VehicleServiceMock: VehicleServicing {
    var result: Single<Vehicle> = .error(VehicleError.network)
    func vehicle(for vin: VIN) -> Single<Vehicle> { result }
}

struct VINTests {
    @Test func acceptsValidVIN() {
        #expect(VIN("1hgcm82633a004352")?.value == "1HGCM82633A004352")
    }
    
    @Test(arguments: ["", "1HGCM82633A00435", "1HGCM82633A0043521", "1HGCM82633I004352", "1HGCM8263-A004352"])
    func rejectsInvalidVIN(text: String) {
        #expect(VIN(text) == nil)
    }
}

struct VehicleModelTests {
    @Test func buildsTitleAndSkipsEmptyValues() throws {
        let vehicle = try #require(Vehicle(fields: [
            "ErrorCode": "0",
            "Make": "HONDA",
            "Model": "Accord",
            "ModelYear": "2003",
            "DisplacementL": "2.998832712",
            "DriveType": "",
        ]))

        #expect(vehicle.title == "2003 Honda Accord")
        #expect(vehicle.details.contains(VehicleDetail(title: "Engine", value: "3.0 L")))
        #expect(!vehicle.details.contains { $0.title == "Drive" })
    }

    @Test func returnsNilWithoutMake() {
        #expect(Vehicle(fields: ["ErrorCode": "0", "Make": "", "Model": "Accord"]) == nil)
    }

    @Test(arguments: ["1", "1,5,14", ""])
    func returnsNilWhenVINHasErrors(errorCode: String) {
        #expect(Vehicle(fields: ["ErrorCode": errorCode, "Make": "TESLA", "Model": "Model 3"]) == nil)
    }
}

final class HomeViewModelTests {
    let vinText = PublishSubject<String>()
    let checkTap = PublishSubject<Void>()
    let viewModel = HomeViewModel()
    let disposeBag = DisposeBag()

    var text = ""
    var counter = ""
    var isCheckEnabled = false
    var requestedVIN: VIN?

    init() {
        let output = viewModel.transform(.init(vinText: vinText, checkTap: checkTap, settingsTap: .never()))
        output.vinText.drive(onNext: { self.text = $0 }).disposed(by: disposeBag)
        output.counter.drive(onNext: { self.counter = $0 }).disposed(by: disposeBag)
        output.isCheckEnabled.drive(onNext: { self.isCheckEnabled = $0 }).disposed(by: disposeBag)
        viewModel.didRequestCheck.subscribe(onNext: { self.requestedVIN = $0 }).disposed(by: disposeBag)
    }

    @Test func cleansTextAndCountsCharacters() {
        vinText.onNext("1hg-cm 82")
        #expect(text == "1HGCM82")
        #expect(counter == "7/17")
        #expect(!isCheckEnabled)
    }

    @Test func validVINEnablesCheck() {
        vinText.onNext("1HGCM82633A004352")
        #expect(isCheckEnabled)

        checkTap.onNext(())
        #expect(requestedVIN?.value == "1HGCM82633A004352")
    }

    @Test func invalidVINDoesNotRequestCheck() {
        vinText.onNext("1HGCM")
        checkTap.onNext(())
        #expect(requestedVIN == nil)
    }
}

final class VehicleDetailsViewModelTests {
    let service = VehicleServiceMock()
    let disposeBag = DisposeBag()

    var title = ""
    var details: [VehicleDetail] = []
    var isLoading = false
    var errorMessage: String?

    func load() {
        let viewModel = VehicleDetailsViewModel(vin: VIN("1HGCM82633A004352")!, service: service)
        let output = viewModel.transform(.init(load: .just(()), reportSelected: .never()))
        output.title.drive(onNext: { self.title = $0 }).disposed(by: disposeBag)
        output.details.drive(onNext: { self.details = $0 }).disposed(by: disposeBag)
        output.isLoading.drive(onNext: { self.isLoading = $0 }).disposed(by: disposeBag)
        output.errorMessage.drive(onNext: { self.errorMessage = $0 }).disposed(by: disposeBag)
    }

    @Test func showsVehicleOnSuccess() {
        let vehicle = Vehicle(fields: ["ErrorCode": "0", "Make": "HONDA", "Model": "Accord", "ModelYear": "2003"])!
        service.result = .just(vehicle)

        load()

        #expect(title == "2003 Honda Accord")
        #expect(details == vehicle.details)
        #expect(!isLoading)
        #expect(errorMessage == nil)
    }

    @Test func showsErrorOnFailure() {
        service.result = .error(VehicleError.notFound)

        load()

        #expect(title == "1HGCM82633A004352")
        #expect(details.isEmpty)
        #expect(!isLoading)
        #expect(errorMessage == VehicleError.notFound.errorDescription)
    }
}

struct ReportLinkTests {
    let vin = VIN("1HGCM82633A004352")!

    @Test func includesCarfaxAndCopartWithVIN() {
        let links = ReportLink.all(for: vin)

        #expect(links.contains { $0.title.contains("Carfax") && $0.url.host == "www.carfax.com" })
        #expect(links.contains { $0.url.host == "www.copart.com" && $0.url.absoluteString.contains(vin.value) })
        #expect(links.allSatisfy { $0.url.scheme == "https" })
    }

    @Test func tappingReportOpensItsURL() {
        let viewModel = VehicleDetailsViewModel(vin: vin, service: VehicleServiceMock())
        let reportSelected = PublishSubject<ReportLink>()
        var openedURL: URL?
        let disposable = viewModel.didRequestReport.subscribe(onNext: { openedURL = $0 })

        _ = viewModel.transform(.init(load: .never(), reportSelected: reportSelected))
        reportSelected.onNext(viewModel.reportLinks[2])

        #expect(openedURL == viewModel.reportLinks[2].url)
        disposable.dispose()
    }
}
