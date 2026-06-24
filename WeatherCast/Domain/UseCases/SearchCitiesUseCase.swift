import Foundation
import Combine

// MARK: - Use Case: Search Cities

protocol SearchCitiesUseCaseProtocol {
    func execute(query: String) -> AnyPublisher<[CitySearchResultEntity], WeatherError>
}

final class SearchCitiesUseCase: SearchCitiesUseCaseProtocol {
    private let repository: WeatherRepositoryProtocol

    init(repository: WeatherRepositoryProtocol) {
        self.repository = repository
    }

    func execute(query: String) -> AnyPublisher<[CitySearchResultEntity], WeatherError> {
        repository.searchCities(query: query)
    }
}
