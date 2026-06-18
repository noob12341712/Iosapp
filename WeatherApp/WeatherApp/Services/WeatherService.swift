import Foundation

protocol WeatherServicing {
    func weather(for city: String) async throws -> WeatherSummary
}

enum WeatherServiceError: LocalizedError {
    case cityNotFound

    var errorDescription: String? {
        switch self {
        case .cityNotFound:
            return "We couldn't find that city. Try New York, London, Tokyo, Sydney, or San Francisco."
        }
    }
}

struct MockWeatherService: WeatherServicing {
    private let samples: [String: WeatherSummary] = [
        "new york": WeatherSummary(
            city: "New York",
            condition: "Partly Cloudy",
            symbolName: "cloud.sun.fill",
            temperature: 72,
            high: 78,
            low: 64,
            humidity: 58,
            windSpeed: 9,
            hourly: [
                .init(hour: "Now", symbolName: "cloud.sun.fill", temperature: 72),
                .init(hour: "1 PM", symbolName: "sun.max.fill", temperature: 74),
                .init(hour: "2 PM", symbolName: "sun.max.fill", temperature: 76),
                .init(hour: "3 PM", symbolName: "cloud.fill", temperature: 75),
                .init(hour: "4 PM", symbolName: "cloud.rain.fill", temperature: 71)
            ],
            daily: [
                .init(day: "Today", symbolName: "cloud.sun.fill", high: 78, low: 64),
                .init(day: "Fri", symbolName: "sun.max.fill", high: 81, low: 66),
                .init(day: "Sat", symbolName: "cloud.rain.fill", high: 73, low: 62),
                .init(day: "Sun", symbolName: "wind", high: 70, low: 60),
                .init(day: "Mon", symbolName: "sun.max.fill", high: 79, low: 65)
            ]),
        "london": WeatherSummary(city: "London", condition: "Light Rain", symbolName: "cloud.drizzle.fill", temperature: 61, high: 64, low: 54, humidity: 76, windSpeed: 12, hourly: [.init(hour: "Now", symbolName: "cloud.drizzle.fill", temperature: 61), .init(hour: "1 PM", symbolName: "cloud.rain.fill", temperature: 60), .init(hour: "2 PM", symbolName: "cloud.fill", temperature: 62), .init(hour: "3 PM", symbolName: "cloud.sun.fill", temperature: 63)], daily: [.init(day: "Today", symbolName: "cloud.drizzle.fill", high: 64, low: 54), .init(day: "Fri", symbolName: "cloud.fill", high: 66, low: 55), .init(day: "Sat", symbolName: "sun.max.fill", high: 70, low: 57)]),
        "tokyo": WeatherSummary(city: "Tokyo", condition: "Sunny", symbolName: "sun.max.fill", temperature: 84, high: 88, low: 74, humidity: 62, windSpeed: 6, hourly: [.init(hour: "Now", symbolName: "sun.max.fill", temperature: 84), .init(hour: "1 PM", symbolName: "sun.max.fill", temperature: 86), .init(hour: "2 PM", symbolName: "sun.max.fill", temperature: 88), .init(hour: "3 PM", symbolName: "cloud.sun.fill", temperature: 85)], daily: [.init(day: "Today", symbolName: "sun.max.fill", high: 88, low: 74), .init(day: "Fri", symbolName: "cloud.sun.fill", high: 86, low: 73), .init(day: "Sat", symbolName: "cloud.bolt.rain.fill", high: 80, low: 71)]),
        "sydney": WeatherSummary(city: "Sydney", condition: "Breezy", symbolName: "wind", temperature: 67, high: 70, low: 58, humidity: 52, windSpeed: 17, hourly: [.init(hour: "Now", symbolName: "wind", temperature: 67), .init(hour: "1 PM", symbolName: "cloud.sun.fill", temperature: 68), .init(hour: "2 PM", symbolName: "sun.max.fill", temperature: 70), .init(hour: "3 PM", symbolName: "wind", temperature: 66)], daily: [.init(day: "Today", symbolName: "wind", high: 70, low: 58), .init(day: "Fri", symbolName: "sun.max.fill", high: 72, low: 59), .init(day: "Sat", symbolName: "cloud.fill", high: 68, low: 57)]),
        "san francisco": WeatherSummary(city: "San Francisco", condition: "Foggy", symbolName: "cloud.fog.fill", temperature: 59, high: 64, low: 52, humidity: 81, windSpeed: 14, hourly: [.init(hour: "Now", symbolName: "cloud.fog.fill", temperature: 59), .init(hour: "1 PM", symbolName: "cloud.fog.fill", temperature: 61), .init(hour: "2 PM", symbolName: "cloud.sun.fill", temperature: 63), .init(hour: "3 PM", symbolName: "wind", temperature: 60)], daily: [.init(day: "Today", symbolName: "cloud.fog.fill", high: 64, low: 52), .init(day: "Fri", symbolName: "cloud.sun.fill", high: 66, low: 53), .init(day: "Sat", symbolName: "sun.max.fill", high: 69, low: 54)])
    ]

    func weather(for city: String) async throws -> WeatherSummary {
        try await Task.sleep(nanoseconds: 350_000_000)
        let key = city.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard let summary = samples[key] else { throw WeatherServiceError.cityNotFound }
        return summary
    }
}
