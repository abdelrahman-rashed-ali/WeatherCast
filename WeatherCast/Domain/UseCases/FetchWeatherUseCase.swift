import Foundation
import Combine

// MARK: - Use Case: Fetch Weather

protocol FetchWeatherUseCaseProtocol {
    func execute(query: String) -> AnyPublisher<WeatherEntity, WeatherError>
}

final class FetchWeatherUseCase: FetchWeatherUseCaseProtocol {
    private let repository: WeatherRepositoryProtocol

    init(repository: WeatherRepositoryProtocol) {
        self.repository = repository
    }

    func execute(query: String) -> AnyPublisher<WeatherEntity, WeatherError> {
        repository.fetchWeather(for: query)
    }
}
