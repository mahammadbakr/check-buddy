import Foundation

struct ReportLink: Equatable {
    let title: String
    let url: URL

    static func all(for vin: VIN) -> [ReportLink] {
        [
            ReportLink(title: "Carfax Report", url: URL(string: "https://www.carfax.com/vehicle-history-reports/")!),
            ReportLink(title: "AutoCheck Report", url: URL(string: "https://www.autocheck.com/vehiclehistory/")!),
            ReportLink(title: "Search on Copart", url: URL(string: "https://www.copart.com/lotSearchResults?free=true&query=\(vin.value)")!),
            ReportLink(title: "Search on IAAI", url: URL(string: "https://www.iaai.com/Search?Keyword=\(vin.value)")!),
            ReportLink(title: "NICB VINCheck (Free)", url: URL(string: "https://www.nicb.org/vincheck")!),
            ReportLink(title: "NMVTIS Report Providers", url: URL(string: "https://vehiclehistory.bja.ojp.gov/nmvtis_vehiclehistory")!),
        ]
    }
}
