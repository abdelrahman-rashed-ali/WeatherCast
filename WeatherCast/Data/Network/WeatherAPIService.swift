import Foundation
import Combine


protocol WeatherAPIServiceProtocol {
    func fetchWeather(urlString: String) -> AnyPublisher<WeatherResponseDTO, WeatherError>
    func searchCities(urlString: String) -> AnyPublisher<[CitySearchResultDTO], WeatherError>
}

final class WeatherAPIService: WeatherAPIServiceProtocol {
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func fetchWeather(urlString: String) -> AnyPublisher<WeatherResponseDTO, WeatherError> {
        request(urlString: urlString)
    }

    func searchCities(urlString: String) -> AnyPublisher<[CitySearchResultDTO], WeatherError> {
        request(urlString: urlString)
    }

    private func request<T: Decodable>(urlString: String) -> AnyPublisher<T, WeatherError> {
        guard let url = URL(string: urlString) else {
            return Fail(error: WeatherError.invalidURL).eraseToAnyPublisher()
        }

        return session.dataTaskPublisher(for: url)
            .mapError { WeatherError.networkError($0) }
            .flatMap { data, _ -> AnyPublisher<T, WeatherError> in
                Just(data)
                    .decode(type: T.self, decoder: JSONDecoder())
                    .mapError { WeatherError.decodingError($0) }
                    .eraseToAnyPublisher()
            }
            .eraseToAnyPublisher()
    }
}
