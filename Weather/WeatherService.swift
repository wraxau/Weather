import Foundation

class WeatherService {
    static let shared = WeatherService()
    private init() {}
    
    private let apiKey = "OPENWEATHER_API_KEY"
    
    func fetchWeather(for city: String) async throws -> WeatherResponse {
        guard let encodedCity = city.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) else {
            throw NSError(domain: "WeatherService", code: 1, userInfo: [NSLocalizedDescriptionKey: "Неверное название города"])
        }
        
        let urlString = "https://api.openweathermap.org/data/2.5/weather?q=\(encodedCity)&appid=\(apiKey)&units=metric"
        guard let url = URL(string: urlString) else {
            throw NSError(domain: "WeatherService", code: 2, userInfo: [NSLocalizedDescriptionKey: "Ошибка формирования URL"])
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(WeatherResponse.self, from: data)
    }
}
