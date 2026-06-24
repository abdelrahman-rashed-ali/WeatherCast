import Foundation


struct WeatherEntity {
    let location: LocationEntity
    let current: CurrentWeatherEntity
    let forecast: [ForecastDayEntity]
}

struct LocationEntity {
    let name: String
    let region: String
    let country: String
    let lat: Double
    let lon: Double
    let localtime: String
}

struct CurrentWeatherEntity {
    let tempC: Double
    let feelsLikeC: Double
    let humidity: Int
    let pressureMb: Double
    let visibilityKm: Double
    let conditionText: String
    let conditionIcon: String
}

struct ForecastDayEntity: Identifiable {
    var id: String { date }
    let date: String
    let maxTempC: Double
    let minTempC: Double
    let conditionText: String
    let conditionIcon: String
    let hours: [HourEntity]
}

struct HourEntity: Identifiable {
    var id: String { time }
    let time: String
    let tempC: Double
    let conditionText: String
    let conditionIcon: String
}

struct CitySearchResultEntity: Identifiable {
    let id: Int
    let name: String
    let region: String
    let country: String
    let lat: Double
    let lon: Double
}
