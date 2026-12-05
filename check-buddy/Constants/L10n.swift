import Foundation

enum L10n {
    static var bundle = Bundle.main

    enum Common {
        static var ok: String { String(localized: "common_ok", bundle: bundle) }
        static var tryAgain: String { String(localized: "common_try_again", bundle: bundle) }
    }

    enum Onboarding {
        static var welcomeTitle: String { String(localized: "onboarding_welcome_title", bundle: bundle) }
        static var welcomeMessage: String { String(localized: "onboarding_welcome_message", bundle: bundle) }
        static var enterVinTitle: String { String(localized: "onboarding_enter_vin_title", bundle: bundle) }
        static var enterVinMessage: String { String(localized: "onboarding_enter_vin_message", bundle: bundle) }
        static var reportTitle: String { String(localized: "onboarding_report_title", bundle: bundle) }
        static var reportMessage: String { String(localized: "onboarding_report_message", bundle: bundle) }
        static var next: String { String(localized: "onboarding_next", bundle: bundle) }
        static var getStarted: String { String(localized: "onboarding_get_started", bundle: bundle) }
        static var skip: String { String(localized: "onboarding_skip", bundle: bundle) }
    }

    enum Home {
        static var enterVinTitle: String { String(localized: "home_enter_vin_title", bundle: bundle) }
        static var enterVinMessage: String { String(localized: "home_enter_vin_message", bundle: bundle) }
        static var vinPlaceholder: String { String(localized: "home_vin_placeholder", bundle: bundle) }
        static var checkVin: String { String(localized: "home_check_vin", bundle: bundle) }
    }

    enum Vehicle {
        static var year: String { String(localized: "vehicle_year", bundle: bundle) }
        static var make: String { String(localized: "vehicle_make", bundle: bundle) }
        static var model: String { String(localized: "vehicle_model", bundle: bundle) }
        static var trim: String { String(localized: "vehicle_trim", bundle: bundle) }
        static var body: String { String(localized: "vehicle_body", bundle: bundle) }
        static var type: String { String(localized: "vehicle_type", bundle: bundle) }
        static var engine: String { String(localized: "vehicle_engine", bundle: bundle) }
        static var cylinders: String { String(localized: "vehicle_cylinders", bundle: bundle) }
        static var fuel: String { String(localized: "vehicle_fuel", bundle: bundle) }
        static var drive: String { String(localized: "vehicle_drive", bundle: bundle) }
        static var transmission: String { String(localized: "vehicle_transmission", bundle: bundle) }
        static var doors: String { String(localized: "vehicle_doors", bundle: bundle) }
        static var manufacturer: String { String(localized: "vehicle_manufacturer", bundle: bundle) }
        static var builtIn: String { String(localized: "vehicle_built_in", bundle: bundle) }
        static var errorNotFound: String { String(localized: "vehicle_error_not_found", bundle: bundle) }
        static var errorNetwork: String { String(localized: "vehicle_error_network", bundle: bundle) }
    }

    enum Reports {
        static var title: String { String(localized: "reports_title", bundle: bundle) }
        static var carfax: String { String(localized: "reports_carfax", bundle: bundle) }
        static var autoCheck: String { String(localized: "reports_autocheck", bundle: bundle) }
        static var copart: String { String(localized: "reports_copart", bundle: bundle) }
        static var iaai: String { String(localized: "reports_iaai", bundle: bundle) }
        static var nicb: String { String(localized: "reports_nicb", bundle: bundle) }
        static var nmvtis: String { String(localized: "reports_nmvtis", bundle: bundle) }
    }

    enum Settings {
        static var title: String { String(localized: "settings_title", bundle: bundle) }
        static var appearance: String { String(localized: "settings_appearance", bundle: bundle) }
        static var appearanceSystem: String { String(localized: "settings_appearance_system", bundle: bundle) }
        static var appearanceLight: String { String(localized: "settings_appearance_light", bundle: bundle) }
        static var appearanceDark: String { String(localized: "settings_appearance_dark", bundle: bundle) }
        static var language: String { String(localized: "settings_language", bundle: bundle) }
        static var about: String { String(localized: "settings_about", bundle: bundle) }
        static var terms: String { String(localized: "settings_terms", bundle: bundle) }
        static var termsBody: String { String(localized: "settings_terms_body", bundle: bundle) }
        static var support: String { String(localized: "settings_support", bundle: bundle) }
        static var supportAlertTitle: String { String(localized: "settings_support_alert_title", bundle: bundle) }
        static var copyEmail: String { String(localized: "settings_copy_email", bundle: bundle) }

        static func supportAlertMessage(_ email: String) -> String {
            String(format: String(localized: "settings_support_alert_message", bundle: bundle), email)
        }

        static func version(_ version: String, build: String) -> String {
            String(format: String(localized: "settings_version", bundle: bundle), version, build)
        }
    }
}
