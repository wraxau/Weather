import SwiftUI

struct ContentView: View {
    
    @AppStorage("lastCity") private var lastCity: String = "Moscow"
    @State private var city: String = UserDefaults.standard.string(forKey: "lastCity") ?? "Moscow"
    @State private var weather: WeatherResponse?
    @State private var isLoading = false
    @State private var errorText = ""
    
    var body: some View {
        
        NavigationStack {
            ZStack {
                backgroundGradient
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 26) {
                        TextField("Город (например, Moscow)", text: $city)
                            .textFieldStyle(.roundedBorder)
                            .padding(.horizontal)
                            .autocapitalization(.none)
                        
                        Button("Показать погоду") {
                            Task {
                                await loadWeather()
                            }
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.indigo)
                        .padding(.horizontal)
                        .disabled(isLoading)
                        
                        contentSection
                    }
                    .padding()
                }
                .refreshable {
                    await loadWeather()
                }
            }
            .navigationTitle("🌤 Weather")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        Task {
                            await loadWeather()
                        }
                    }, label: {
                        Image(systemName: "arrow.clockwise")
                    })
                    .disabled(isLoading)
                }
            }
        }
    }
    
    @ViewBuilder
    private var backgroundGradient: some View {
        if let weather = weather, let condition = weather.weather.first {
            switch condition.type {
            case .clear:
                LinearGradient(
                    colors: [Color.yellow.opacity(0.3), Color.orange.opacity(0.2)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            case .rain, .drizzle, .thunderstorm:
                LinearGradient(
                    colors: [Color.blue.opacity(0.3), Color.cyan.opacity(0.2)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            default:
                LinearGradient(
                    colors: [Color.gray.opacity(0.2), Color.white.opacity(0.1)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            }
        } else {
            LinearGradient(
                colors: [Color.blue.opacity(0.1), Color.white.opacity(0.2)],
                startPoint: .top,
                endPoint: .bottom
            )
        }
    }
    
    @ViewBuilder
    private var contentSection: some View {
        if isLoading {
            ProgressView()
                .scaleEffect(1.5)
                .padding()
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
        } else if let weather = weather {
            weatherCard(for: weather)
        } else if !errorText.isEmpty {
            errorView
        } else {
            welcomeView
        }
    }
    
    @ViewBuilder
    private func weatherCard(for weather: WeatherResponse) -> some View {
        VStack(spacing: 16) {
            // Иконка погоды
            weatherIcon(for: weather.weather.first)
                .frame(width: 80, height: 80)
            
            // Название города
            Text(weather.name)
                .font(.largeTitle)
                .bold()
                .foregroundColor(.primary)
            
            // Температура
            Text("\(Int(weather.main.temp))°C")
                .font(.system(size: 64, weight: .bold))
                .foregroundColor(.primary)
            
            // Описание
            if let description = weather.weather.first?.description {
                Text(description.capitalized)
                    .font(.title3)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 24))
        .shadow(color: .black.opacity(0.1), radius: 10)
    }
    
    @ViewBuilder
    private func weatherIcon(for condition: WeatherCondition?) -> some View {
        if let condition = condition {
            if condition.hasPrecipitation {
                // Показываем анимированную иконку ТОЛЬКО для осадков
                CloudIconView()
            } else {
                // Для всего остального — статичная иконка
                Image(systemName: condition.systemImage)
                    .font(.system(size: 60))
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.3), radius: 5)
            }
        } else {
            Image(systemName: "cloud.fill")
                .font(.system(size: 60))
        }
    }
    
    @ViewBuilder
    private var errorView: some View {
        VStack(spacing: 12) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 40))
                .foregroundColor(.red)
            Text(errorText)
                .font(.headline)
                .foregroundColor(.red)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
    
    @ViewBuilder
    private var welcomeView: some View {
        VStack(spacing: 16) {
            Image(systemName: "cloud.sun.fill")
                .font(.system(size: 60))
                .foregroundColor(.white)
                .shadow(color: .black.opacity(0.2), radius: 5)
            Text("Введите город,\nчтобы узнать погоду")
                .font(.title2)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 24))
    }

    
    private func loadWeather() async {
        isLoading = true
        errorText = ""
        
        do {
            let response = try await WeatherService.shared.fetchWeather(for: city)
            weather = response
            lastCity = city
             
        } catch {
            errorText = error.localizedDescription
        }
        
        isLoading = false
    }
    
}
#Preview {
    ContentView()
}
