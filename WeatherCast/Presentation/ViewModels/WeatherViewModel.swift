import Foundation
import Combine


final class WeatherViewModel: ObservableObject {

    @Published var weather: WeatherEntity?
    @Published var searchResults: [CitySearchResultEntity] = []
    @Published var savedLocations: [CitySearchResultEntity] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let fetchWeatherUseCase: FetchWeatherUseCaseProtocol
    private let searchCitiesUseCase: SearchCitiesUseCaseProtocol
    private var cancellables = Set<AnyCancellable>()

    init(fetchWeatherUseCase: FetchWeatherUseCaseProtocol,
         searchCitiesUseCase: SearchCitiesUseCaseProtocol) {
        self.fetchWeatherUseCase = fetchWeatherUseCase
        self.searchCitiesUseCase = searchCitiesUseCase
        fetchWeather(for: "Cairo")
    }


    func fetchWeather(for query: String) {
        isLoading = true
        errorMessage = nil

        fetchWeatherUseCase.execute(query: query)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                self?.isLoading = false
                if case .failure(let error) = completion {
                    self?.errorMessage = error.errorDescription
                }
            } receiveValue: { [weak self] entity in
                self?.weather = entity
            }
            .store(in: &cancellables)
    }

    func searchCities(query: String) {
        guard !query.isEmpty else {
            searchResults = []
            return
        }

        searchCitiesUseCase.execute(query: query)
            .receive(on: DispatchQueue.main)
            .sink { _ in } receiveValue: { [weak self] results in
                self?.searchResults = results
            }
            .store(in: &cancellables)
    }

    func selectCity(_ result: CitySearchResultEntity) {
        fetchWeather(for: "\(result.lat),\(result.lon)")
        saveLocation(result)
    }

    func saveLocation(_ result: CitySearchResultEntity) {
        if !savedLocations.contains(where: { $0.id == result.id }) {
            savedLocations.append(result)
        }
    }

    func removeLocation(at offsets: IndexSet) {
        savedLocations.remove(atOffsets: offsets)
    }


    var isMorning: Bool {
        let hour = Calendar.current.component(.hour, from: Date())
        return hour >= 5 && hour < 18
    }

    func dayLabel(for index: Int) -> String {
        switch index {
        case 0: return "Today"
        default:
            let formatter = DateFormatter()
            formatter.dateFormat = "EEE"
            let date = Calendar.current.date(byAdding: .day, value: index, to: Date()) ?? Date()
            return formatter.string(from: date)
        }
    }

    func iconURL(from path: String) -> URL? {
        let cleaned = path.hasPrefix("//") ? "https:" + path : path
        return URL(string: cleaned)
    }

    func hoursFromNow(for day: ForecastDayEntity) -> [HourEntity] {
        let currentHour = Calendar.current.component(.hour, from: Date())
        guard day.date == weather?.forecast.first?.date else { return day.hours }
        return day.hours.filter { hour in
            let parts = hour.time.split(separator: " ")
            guard parts.count == 2,
                  let h = Int(parts[1].split(separator: ":").first ?? "") else { return true }
            return h >= currentHour
        }
    }

    func formatHourLabel(_ timeString: String) -> String {
        let parts = timeString.split(separator: " ")
        guard parts.count == 2,
              let hour = Int(parts[1].split(separator: ":").first ?? "") else { return timeString }

        let currentHour = Calendar.current.component(.hour, from: Date())
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let todayStr = formatter.string(from: Date())

        if String(parts[0]) == todayStr && hour == currentHour { return "Now" }
        if hour == 0 { return "12AM" }
        if hour < 12 { return "\(hour)AM" }
        if hour == 12 { return "12PM" }
        return "\(hour - 12)PM"
    }
}
