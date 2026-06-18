import SwiftUI

struct WeatherDashboardView: View {
    @StateObject var viewModel: WeatherViewModel

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(colors: [.blue, .cyan, .indigo], startPoint: .topLeading, endPoint: .bottomTrailing)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 20) {
                        searchBar

                        if viewModel.isLoading {
                            ProgressView("Loading forecast…")
                                .padding()
                                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 18))
                        } else if let weather = viewModel.weather {
                            currentWeatherCard(weather)
                            forecastSection(title: "Hourly Forecast") {
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 12) {
                                        ForEach(weather.hourly) { item in
                                            forecastPill(title: item.hour, symbolName: item.symbolName, subtitle: "\(item.temperature)°")
                                        }
                                    }
                                    .padding(.horizontal)
                                }
                            }
                            forecastSection(title: "5-Day Forecast") {
                                VStack(spacing: 12) {
                                    ForEach(weather.daily) { day in
                                        HStack {
                                            Text(day.day).frame(width: 70, alignment: .leading)
                                            Image(systemName: day.symbolName).symbolRenderingMode(.multicolor)
                                            Spacer()
                                            Text("H: \(day.high)°")
                                            Text("L: \(day.low)°").foregroundStyle(.secondary)
                                        }
                                        .font(.headline)
                                    }
                                }
                                .padding()
                            }
                        }

                        if let errorMessage = viewModel.errorMessage {
                            Text(errorMessage)
                                .font(.callout)
                                .foregroundStyle(.white)
                                .padding()
                                .background(.red.opacity(0.75), in: RoundedRectangle(cornerRadius: 16))
                        }
                    }
                    .padding(.vertical)
                }
            }
            .navigationTitle("Weatherly")
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }

    private var searchBar: some View {
        HStack {
            TextField("Search city", text: $viewModel.query)
                .textFieldStyle(.roundedBorder)
                .submitLabel(.search)
                .onSubmit { Task { await viewModel.search() } }

            Button {
                Task { await viewModel.search() }
            } label: {
                Label("Search", systemImage: "magnifyingglass")
                    .labelStyle(.iconOnly)
                    .padding(10)
                    .background(.white.opacity(0.25), in: Circle())
            }
            .tint(.white)
        }
        .padding(.horizontal)
    }

    private func currentWeatherCard(_ weather: WeatherSummary) -> some View {
        VStack(spacing: 12) {
            Text(weather.city).font(.largeTitle.bold())
            Image(systemName: weather.symbolName)
                .font(.system(size: 78))
                .symbolRenderingMode(.multicolor)
            Text("\(weather.temperature)°").font(.system(size: 72, weight: .thin))
            Text(weather.condition).font(.title3.weight(.semibold))
            HStack(spacing: 22) {
                metric("High", "\(weather.high)°")
                metric("Low", "\(weather.low)°")
                metric("Humidity", "\(weather.humidity)%")
                metric("Wind", "\(weather.windSpeed) mph")
            }
        }
        .foregroundStyle(.white)
        .padding()
        .frame(maxWidth: .infinity)
        .background(.white.opacity(0.18), in: RoundedRectangle(cornerRadius: 28))
        .padding(.horizontal)
    }

    private func forecastSection<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title).font(.headline).foregroundStyle(.white).padding(.horizontal)
            content()
        }
    }

    private func forecastPill(title: String, symbolName: String, subtitle: String) -> some View {
        VStack(spacing: 8) {
            Text(title).font(.caption.weight(.semibold))
            Image(systemName: symbolName).symbolRenderingMode(.multicolor)
            Text(subtitle).font(.headline)
        }
        .foregroundStyle(.primary)
        .padding()
        .frame(width: 82)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 18))
    }

    private func metric(_ title: String, _ value: String) -> some View {
        VStack {
            Text(title).font(.caption)
            Text(value).font(.headline)
        }
    }
}

#Preview {
    WeatherDashboardView(viewModel: WeatherViewModel(service: MockWeatherService()))
}
