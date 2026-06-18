import SwiftUI

@main
struct WeatherAppApp: App {
    var body: some Scene {
        WindowGroup {
            WeatherDashboardView(viewModel: WeatherViewModel(service: MockWeatherService()))
        }
    }
}
