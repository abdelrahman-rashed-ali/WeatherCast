import SwiftUI

struct WeatherMainView: View {
    @EnvironmentObject var viewModel: WeatherViewModel
    @State private var showSearch = false

    private var isMorning: Bool { viewModel.isMorning }
    private var textColor: Color { isMorning ? .black : .white }
    private var bgImage: String { isMorning ? "morning_bg" : "evening_bg" }

    var body: some View {
        ZStack {
            backgroundView

            if viewModel.isLoading {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: textColor))
                    .scaleEffect(1.5)
            } else if let weather = viewModel.weather {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 0) {
                        topSection(weather: weather)
                            .padding(.top, 60)
                        forecastSection(weather: weather)
                            .padding(.top, 24)
                        detailsSection(weather: weather)
                            .padding(.top, 16)
                            .padding(.bottom, 40)
                    }
                    .padding(.horizontal, 20)
                }
            } else if let error = viewModel.errorMessage {
                errorView(message: error)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button { showSearch = true } label: {
                    Image(systemName: "magnifyingglass").foregroundColor(textColor)
                }
            }
        }
        .sheet(isPresented: $showSearch) {
            SearchView().environmentObject(viewModel)
        }
        .ignoresSafeArea()
    }


    @ViewBuilder
    private var backgroundView: some View {
        if UIImage(named: bgImage) != nil {
            Image(bgImage).resizable().scaledToFill().ignoresSafeArea()
        } else {
            LinearGradient(
                gradient: Gradient(colors: isMorning
                    ? [Color(red: 0.53, green: 0.81, blue: 0.98), Color(red: 1, green: 0.85, blue: 0.4)]
                    : [Color(red: 0.05, green: 0.05, blue: 0.2), Color(red: 0.1, green: 0.05, blue: 0.3)]),
                startPoint: .top, endPoint: .bottom
            ).ignoresSafeArea()
        }
    }


    private func topSection(weather: WeatherEntity) -> some View {
        VStack(spacing: 4) {
            Text(weather.location.name)
                .font(.system(size: 32, weight: .semibold))
                .foregroundColor(textColor)

            Text("\(Int(weather.current.tempC))°")
                .font(.system(size: 72, weight: .thin))
                .foregroundColor(textColor)

            Text(weather.current.conditionText)
                .font(.system(size: 20))
                .foregroundColor(textColor)

            if let today = weather.forecast.first {
                Text("H:\(Int(today.maxTempC))° L:\(Int(today.minTempC))°")
                    .font(.system(size: 16))
                    .foregroundColor(textColor)
            }

            AsyncImage(url: viewModel.iconURL(from: weather.current.conditionIcon)) { image in
                image.resizable().scaledToFit()
            } placeholder: {
                Image(systemName: "cloud.sun")
                    .font(.system(size: 50))
                    .foregroundColor(textColor)
            }
            .frame(width: 80, height: 80)
        }
    }


    private func forecastSection(weather: WeatherEntity) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("3-DAY FORECAST")
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(textColor.opacity(0.6))
                .padding(.bottom, 8)

            VStack(spacing: 0) {
                ForEach(Array(weather.forecast.enumerated()), id: \.offset) { index, day in
                    NavigationLink(destination:
                        HourlyView(forecastDay: day).environmentObject(viewModel)
                    ) {
                        HStack {
                            Text(viewModel.dayLabel(for: index))
                                .font(.system(size: 16))
                                .foregroundColor(textColor)
                                .frame(width: 70, alignment: .leading)

                            AsyncImage(url: viewModel.iconURL(from: day.conditionIcon)) { image in
                                image.resizable().scaledToFit()
                            } placeholder: {
                                Image(systemName: "cloud").foregroundColor(textColor)
                            }
                            .frame(width: 32, height: 32)

                            Spacer()

                            Text("\(Int(day.minTempC))° - \(Int(day.maxTempC))°")
                                .font(.system(size: 16))
                                .foregroundColor(textColor)
                        }
                        .padding(.vertical, 10)
                    }

                    if index < weather.forecast.count - 1 {
                        Divider().background(textColor.opacity(0.3))
                    }
                }
            }
            .padding(.horizontal, 12)
            .background(Color.white.opacity(0.15))
            .cornerRadius(12)
        }
    }


    private func detailsSection(weather: WeatherEntity) -> some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                detailCard(title: "VISIBILITY", value: "\(Int(weather.current.visibilityKm)) km")
                detailCard(title: "HUMIDITY",   value: "\(weather.current.humidity)%")
            }
            HStack(spacing: 12) {
                detailCard(title: "FEELS LIKE", value: "\(Int(weather.current.feelsLikeC))°")
                detailCard(title: "PRESSURE",   value: "\(Int(weather.current.pressureMb))")
            }
        }
    }

    private func detailCard(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(textColor.opacity(0.6))
            Text(value)
                .font(.system(size: 28, weight: .medium))
                .foregroundColor(textColor)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color.white.opacity(0.15))
        .cornerRadius(12)
    }


    private func errorView(message: String) -> some View {
        VStack(spacing: 12) {
            Image(systemName: "exclamationmark.triangle")
                .font(.system(size: 40))
                .foregroundColor(textColor)
            Text(message)
                .foregroundColor(textColor)
                .multilineTextAlignment(.center)
            Button("Retry") { viewModel.fetchWeather(for: "Cairo") }
                .foregroundColor(textColor)
        }
        .padding()
    }
}
