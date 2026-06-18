import Foundation

@MainActor
final class WeatherViewModel: ObservableObject {
    @Published var query = "New York"
    @Published private(set) var weather: WeatherSummary?
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?

    private let service: WeatherServicing

    init(service: WeatherServicing) {
        self.service = service
        Task { await search() }
    }

    func search() async {
        guard !query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            errorMessage = "Enter a city to see the forecast."
            return
        }

        isLoading = true
        errorMessage = nil

        do {
            weather = try await service.weather(for: query)
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
