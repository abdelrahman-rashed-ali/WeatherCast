import Foundation
import Combine


final class WeatherRepositoryImpl: WeatherRepositoryProtocol {
    private let apiService: WeatherAPIServiceProtocol
    private let apiKey: String

    init(apiService: WeatherAPIServiceProtocol, apiKey: String) {
        self.apiService = apiService
        self.apiKey = apiKey
    }

    func fetchWeather(for query: String) -> AnyPublisher<WeatherEntity, WeatherError> {
        guard let encoded = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) else {
            return Fail(error: WeatherError.invalidURL).eraseToAnyPublisher()
        }
        let urlString = "https://api.weatherapi.com/v1/forecast.json?key=\(apiKey)&q=\(encoded)&days=3&aqi=no&alerts=no"
        return apiService.fetchWeather(urlString: urlString)
            .map { $0.toDomain() }
            .eraseToAnyPublisher()
    }

    func searchCities(query: String) -> AnyPublisher<[CitySearchResultEntity], WeatherError> {
        guard let encoded = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) else {
            return Fail(error: WeatherError.invalidURL).eraseToAnyPublisher()
        }
        let urlString = "https://api.weatherapi.com/v1/search.json?key=\(apiKey)&q=\(encoded)"
        return apiService.searchCities(urlString: urlString)
            .map { $0.map { $0.toDomain() } }
            .eraseToAnyPublisher()
    }
}
