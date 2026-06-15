import Foundation

enum WindSpeedUnit: String, Sendable, CaseIterable, Identifiable, Codable {
    case kilometersPerHour
    case milesPerHour
    case metersPerSecond

    var id: String { rawValue }

    var displayName: String {
        switch self {
            case .kilometersPerHour: String(localized: "Kilometres per hour (km/h)")
            case .milesPerHour: String(localized: "Miles per hour (mph)")
            case .metersPerSecond: String(localized: "Metres per second (m/s)")
        }
    }

    var unitSpeed: UnitSpeed {
        switch self {
            case .kilometersPerHour: .kilometersPerHour
            case .milesPerHour: .milesPerHour
            case .metersPerSecond: .metersPerSecond
        }
    }
}
