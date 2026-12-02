import Foundation

struct VehicleDetail: Equatable {
    let title: String
    let value: String
}

struct Vehicle: Equatable {
    let title: String
    let details: [VehicleDetail]

    init?(fields: [String: String]) {
        guard fields["ErrorCode"] == "0", let make = fields["Make"], !make.isEmpty else { return nil }

        title = [fields["ModelYear"], make.capitalized, fields["Model"]]
            .compactMap { $0 }
            .filter { !$0.isEmpty }
            .joined(separator: " ")

        let engineSize = fields["DisplacementL"].flatMap(Double.init).map { String(format: "%.1f L", $0) }

        let rows: [(String, String?)] = [
            ("Year", fields["ModelYear"]),
            ("Make", make.capitalized),
            ("Model", fields["Model"]),
            ("Trim", fields["Trim"]),
            ("Body", fields["BodyClass"]),
            ("Type", fields["VehicleType"]?.capitalized),
            ("Engine", engineSize),
            ("Cylinders", fields["EngineCylinders"]),
            ("Fuel", fields["FuelTypePrimary"]),
            ("Drive", fields["DriveType"]),
            ("Transmission", fields["TransmissionStyle"]),
            ("Doors", fields["Doors"]),
            ("Manufacturer", fields["Manufacturer"]?.capitalized),
            ("Built in", fields["PlantCountry"]?.capitalized),
        ]

        details = rows.compactMap { title, value in
            guard let value, !value.isEmpty, value != "Not Applicable" else { return nil }
            return VehicleDetail(title: title, value: value)
        }
    }
}
