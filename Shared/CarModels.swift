import Foundation

struct CarStatus: Codable {
    var brandName: String
    var model: String
    var fuelPercent: Double
    var batteryPercent: Double
    var rangeKm: Int
    var tempC: Int
    var locked: Bool
    var frontLeftPSI: Double
    var frontRightPSI: Double
    var rearLeftPSI: Double
    var rearRightPSI: Double
    var doorsClosed: Bool
    var windowsClosed: Bool
    var syncDate: Date

    static func demo(for date: Date = Date()) -> CarStatus {
        let cal = Calendar.current
        let hour = Double(cal.component(.hour, from: date))
        // 用小时数做确定性微变：油量缓慢下降、续航随之变化
        let fuel = max(0.18, 0.72 - (hour.truncatingRemainder(dividingBy: 24)) * 0.012)
        let battery = 0.82 - sin(hour / 24 * .pi * 2) * 0.06
        let range = Int(Double(520) * (fuel * 0.55 + battery * 0.45))
        return CarStatus(
            brandName: "Mercedes-Benz",
            model: "S 500 L 4MATIC",
            fuelPercent: fuel,
            batteryPercent: battery,
            rangeKm: range,
            tempC: 21,
            locked: true,
            frontLeftPSI: 2.4,
            frontRightPSI: 2.4,
            rearLeftPSI: 2.5,
            rearRightPSI: 2.5,
            doorsClosed: true,
            windowsClosed: true,
            syncDate: date
        )
    }
}
