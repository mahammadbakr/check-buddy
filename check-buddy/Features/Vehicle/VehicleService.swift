import Foundation
import RxCocoa
import RxSwift

protocol VehicleServicing {
    func vehicle(for vin: VIN) -> Single<Vehicle>
}

enum VehicleError: LocalizedError {
    case notFound
    case network

    var errorDescription: String? {
        switch self {
        case .notFound: "We couldn't find a car for this VIN. Please double-check it."
        case .network: "Something went wrong. Check your connection and try again."
        }
    }
}

final class VehicleService: VehicleServicing {
    private struct Response: Decodable {
        let results: [[String: String?]]

        enum CodingKeys: String, CodingKey {
            case results = "Results"
        }
    }

    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func vehicle(for vin: VIN) -> Single<Vehicle> {
        let url = URL(string: "https://vpic.nhtsa.dot.gov/api/vehicles/DecodeVinValues/\(vin.value)?format=json")!

        return session.rx.data(request: URLRequest(url: url))
            .map { data in
                let response = try JSONDecoder().decode(Response.self, from: data)
                guard let fields = response.results.first?.compactMapValues({ $0 }), let vehicle = Vehicle(fields: fields) else {
                    throw VehicleError.notFound
                }
                return vehicle
            }
            .catch { .error($0 as? VehicleError ?? .network) }
            .asSingle()
    }
}
