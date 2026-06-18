import Foundation

struct WeatherSummary: Identifiable, Equatable {
    let id = UUID()
    let city: String
    let condition: String
    let symbolName: String
    let temperature: Int
    let high: Int
    let low: Int
    let humidity: Int
    let windSpeed: Int
    let hourly: [HourlyForecast]
    let daily: [DailyForecast]
}

struct HourlyForecast: Identifiable, Equatable {
    let id = UUID()
    let hour: String
    let symbolName: String
    let temperature: Int
}

struct DailyForecast: Identifiable, Equatable {
    let id = UUID()
    let day: String
    let symbolName: String
    let high: Int
    let low: Int
}
