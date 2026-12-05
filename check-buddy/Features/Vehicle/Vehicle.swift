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
            (L10n.Vehicle.year, fields["ModelYear"]),
            (L10n.Vehicle.make, make.capitalized),
            (L10n.Vehicle.model, fields["Model"]),
            (L10n.Vehicle.trim, fields["Trim"]),
            (L10n.Vehicle.body, fields["BodyClass"]),
            (L10n.Vehicle.type, fields["VehicleType"]?.capitalized),
            (L10n.Vehicle.engine, engineSize),
            (L10n.Vehicle.cylinders, fields["EngineCylinders"]),
            (L10n.Vehicle.fuel, fields["FuelTypePrimary"]),
            (L10n.Vehicle.drive, fields["DriveType"]),
            (L10n.Vehicle.transmission, fields["TransmissionStyle"]),
            (L10n.Vehicle.doors, fields["Doors"]),
            (L10n.Vehicle.manufacturer, fields["Manufacturer"]?.capitalized),
            (L10n.Vehicle.builtIn, fields["PlantCountry"]?.capitalized),
        ]

        details = rows.compactMap { title, value in
            guard let value, !value.isEmpty, value != "Not Applicable" else { return nil }
            return VehicleDetail(title: title, value: value)
        }
    }
}
