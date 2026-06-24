import Foundation


struct WeatherResponseDTO: Codable {
    let location: LocationDTO
    let current: CurrentDTO
    let forecast: ForecastDTO
}

struct LocationDTO: Codable {
    let name: String
    let region: String
    let country: String
    let lat: Double
    let lon: Double
    let localtime: String
}

struct CurrentDTO: Codable {
    let tempC: Double
    let feelslikeC: Double
    let humidity: Int
    let pressureMb: Double
    let visKm: Double
    let condition: ConditionDTO

    enum CodingKeys: String, CodingKey {
        case tempC = "temp_c"
        case feelslikeC = "feelslike_c"
        case humidity
        case pressureMb = "pressure_mb"
        case visKm = "vis_km"
        case condition
    }
}

struct ConditionDTO: Codable {
    let text: String
    let icon: String
    let code: Int
}

struct ForecastDTO: Codable {
    let forecastday: [ForecastDayDTO]
}

struct ForecastDayDTO: Codable {
    let date: String
    let day: DayDTO
    let hour: [HourDTO]
}

struct DayDTO: Codable {
    let maxtempC: Double
    let mintempC: Double
    let condition: ConditionDTO

    enum CodingKeys: String, CodingKey {
        case maxtempC = "maxtemp_c"
        case mintempC = "mintemp_c"
        case condition
    }
}

struct HourDTO: Codable {
    let time: String
    let tempC: Double
    let condition: ConditionDTO

    enum CodingKeys: String, CodingKey {
        case time
        case tempC = "temp_c"
        case condition
    }
}

struct CitySearchResultDTO: Codable {
    let id: Int
    let name: String
    let region: String
    let country: String
    let lat: Double
    let lon: Double
}


extension WeatherResponseDTO {
    func toDomain() -> WeatherEntity {
        WeatherEntity(
            location: location.toDomain(),
            current: current.toDomain(),
            forecast: forecast.forecastday.map { $0.toDomain() }
        )
    }
}

extension LocationDTO {
    func toDomain() -> LocationEntity {
        LocationEntity(name: name, region: region, country: country,
                       lat: lat, lon: lon, localtime: localtime)
    }
}

extension CurrentDTO {
    func toDomain() -> CurrentWeatherEntity {
        CurrentWeatherEntity(
            tempC: tempC,
            feelsLikeC: feelslikeC,
            humidity: humidity,
            pressureMb: pressureMb,
            visibilityKm: visKm,
            conditionText: condition.text,
            conditionIcon: condition.icon
        )
    }
}

extension ForecastDayDTO {
    func toDomain() -> ForecastDayEntity {
        ForecastDayEntity(
            date: date,
            maxTempC: day.maxtempC,
            minTempC: day.mintempC,
            conditionText: day.condition.text,
            conditionIcon: day.condition.icon,
            hours: hour.map { $0.toDomain() }
        )
    }
}

extension HourDTO {
    func toDomain() -> HourEntity {
        HourEntity(time: time, tempC: tempC,
                   conditionText: condition.text, conditionIcon: condition.icon)
    }
}

extension CitySearchResultDTO {
    func toDomain() -> CitySearchResultEntity {
        CitySearchResultEntity(id: id, name: name, region: region,
                               country: country, lat: lat, lon: lon)
    }
}
