import Foundation
import RxCocoa
import RxSwift
import Testing
@testable import check_buddy

final class OnboardingServiceMock: OnboardingServicing {
    let pages = OnboardingPage.all
    var isCompleted = false
    func complete() { isCompleted = true }
}

final class OnboardingViewModelTests {
    let service = OnboardingServiceMock()
    let pageChanged = PublishSubject<Int>()
    let nextTap = PublishSubject<Void>()
    let skipTap = PublishSubject<Void>()
    let disposeBag = DisposeBag()
    let viewModel: OnboardingViewModel

    var currentPage = -1
    var buttonTitle = ""
    var didFinish = false

    init() {
        viewModel = OnboardingViewModel(service: service)
        let output = viewModel.transform(.init(pageChanged: pageChanged, nextTap: nextTap, skipTap: skipTap))

        output.currentPage.drive(onNext: { self.currentPage = $0 }).disposed(by: disposeBag)
        output.buttonTitle.drive(onNext: { self.buttonTitle = $0 }).disposed(by: disposeBag)
        viewModel.didFinish.subscribe(onNext: { self.didFinish = true }).disposed(by: disposeBag)
    }

    @Test func startsOnFirstPage() {
        #expect(currentPage == 0)
        #expect(buttonTitle == "Next")
    }

    @Test func nextGoesToNextPage() {
        nextTap.onNext(())
        #expect(currentPage == 1)
    }

    @Test func nextOnLastPageFinishes() {
        pageChanged.onNext(2)
        #expect(buttonTitle == "Get Started")

        nextTap.onNext(())
        #expect(didFinish)
        #expect(service.isCompleted)
    }

    @Test func skipFinishes() {
        skipTap.onNext(())
        #expect(didFinish)
        #expect(service.isCompleted)
    }
}

struct OnboardingServiceTests {
    @Test func savesCompletion() {
        let service = OnboardingService(defaults: UserDefaults(suiteName: UUID().uuidString)!)
        #expect(!service.isCompleted)

        service.complete()
        #expect(service.isCompleted)
    }

    @Test func launchStrategy() {
        let service = OnboardingServiceMock()
        #expect(ShowOnboardingOnce(service: service).initialRoute() == .onboarding)

        service.complete()
        #expect(ShowOnboardingOnce(service: service).initialRoute() == .home)
    }
}
