import Foundation
import Combine

// MARK: - Repository Protocol (Domain defines the contract, Data layer fulfils it)

protocol WeatherRepositoryProtocol {
    func fetchWeather(for query: String) -> AnyPublisher<WeatherEntity, WeatherError>
    func searchCities(query: String) -> AnyPublisher<[CitySearchResultEntity], WeatherError>
}

enum WeatherError: LocalizedError {
    case invalidURL
    case networkError(Error)
    case noData
    case decodingError(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL:           return "Invalid URL"
        case .networkError(let e): return e.localizedDescription
        case .noData:              return "No data received"
        case .decodingError:       return "Failed to decode weather data"
        }
    }
}
