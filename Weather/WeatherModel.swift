import Foundation

struct WeatherResponse: Codable {
    let name: String
    let main: MainData
    let weather: [WeatherCondition]
}

struct MainData: Codable {
    let temp: Double          
    
    enum CodingKeys: String, CodingKey {
        case temp
    }
}

struct WeatherCondition: Codable {
    let main: String
    let description: String
    let icon: String
}

extension WeatherCondition {
    enum WeatherType {
        case clear, clouds, rain, snow, thunderstorm, drizzle, unknown
    }
    
    var type: WeatherType {
        switch main.lowercased() {
        case "clear": return .clear
        case "clouds": return .clouds
        case "rain": return .rain
        case "snow": return .snow
        case "thunderstorm": return .thunderstorm
        case "drizzle": return .drizzle
        default: return .unknown
        }
    }
    
    var systemImage: String {
        switch type {
        case .clear: return "sun.max.fill"
        case .clouds: return "cloud.fill"
        case .rain: return "cloud.rain.fill"
        case .snow: return "snow"
        case .thunderstorm: return "cloud.bolt.rain.fill"
        case .drizzle: return "cloud.drizzle.fill"
        case .unknown: return "cloud.fill"
        }
    }
}

extension WeatherCondition {
    var hasPrecipitation: Bool {
        let precipitationIcons = ["09", "10", "11", "13"]
        return precipitationIcons.contains(where: { icon.hasPrefix($0) })
    }
}
