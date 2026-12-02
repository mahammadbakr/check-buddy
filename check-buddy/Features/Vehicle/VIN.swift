import Foundation

struct VIN: Equatable {
    static let length = 17

    let value: String

    init?(_ text: String) {
        let vin = text.uppercased()
        guard vin.range(of: "^[A-HJ-NPR-Z0-9]{17}$", options: .regularExpression) != nil else { return nil }
        value = vin
    }
}
