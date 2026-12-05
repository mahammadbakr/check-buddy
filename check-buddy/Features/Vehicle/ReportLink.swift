import Foundation

struct ReportLink: Equatable {
    let title: String
    let url: URL

    static func all(for vin: VIN) -> [ReportLink] {
        [
            ReportLink(title: L10n.Reports.carfax, url: URL(string: "https://www.carfax.com/vehicle-history-reports/")!),
            ReportLink(title: L10n.Reports.autoCheck, url: URL(string: "https://www.autocheck.com/vehiclehistory/")!),
            ReportLink(title: L10n.Reports.copart, url: URL(string: "https://www.copart.com/lotSearchResults?free=true&query=\(vin.value)")!),
            ReportLink(title: L10n.Reports.iaai, url: URL(string: "https://www.iaai.com/Search?Keyword=\(vin.value)")!),
            ReportLink(title: L10n.Reports.nicb, url: URL(string: "https://www.nicb.org/vincheck")!),
            ReportLink(title: L10n.Reports.nmvtis, url: URL(string: "https://vehiclehistory.bja.ojp.gov/nmvtis_vehiclehistory")!),
        ]
    }
}
