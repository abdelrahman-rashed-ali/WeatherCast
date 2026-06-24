import SwiftUI

// MARK: - Dependency Injection / Composition Root

private func makeWeatherViewModel() -> WeatherViewModel {
    let apiKey = "8e43db1dbc7e47dfb3c200142262306"
    let apiService = WeatherAPIService()
    let repository = WeatherRepositoryImpl(apiService: apiService, apiKey: apiKey)
    let fetchWeatherUseCase = FetchWeatherUseCase(repository: repository)
    let searchCitiesUseCase = SearchCitiesUseCase(repository: repository)
    return WeatherViewModel(
        fetchWeatherUseCase: fetchWeatherUseCase,
        searchCitiesUseCase: searchCitiesUseCase
    )
}

@main
struct WeatherCastApp: App {
    @StateObject private var viewModel = makeWeatherViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
        }
    }
}
