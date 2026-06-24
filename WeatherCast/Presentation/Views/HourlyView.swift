import SwiftUI

struct HourlyView: View {
    @EnvironmentObject var viewModel: WeatherViewModel
    let forecastDay: ForecastDayEntity

    private var isMorning: Bool { viewModel.isMorning }
    private var textColor: Color { isMorning ? .black : .white }
    private var bgImage: String { isMorning ? "morning_bg" : "evening_bg" }

    private var displayHours: [HourEntity] {
        viewModel.hoursFromNow(for: forecastDay)
    }

    var body: some View {
        ZStack {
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

            List(displayHours) { hour in
                HStack {
                    Text(viewModel.formatHourLabel(hour.time))
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(textColor)
                        .frame(width: 70, alignment: .leading)

                    AsyncImage(url: viewModel.iconURL(from: hour.conditionIcon)) { image in
                        image.resizable().scaledToFit()
                    } placeholder: {
                        Image(systemName: "cloud").foregroundColor(textColor)
                    }
                    .frame(width: 40, height: 40)

                    Spacer()

                    Text("\(Int(hour.tempC))°")
                        .font(.system(size: 24, weight: .medium))
                        .foregroundColor(textColor)
                }
                .padding(.vertical, 4)
                .listRowBackground(Color.clear)
                .listRowSeparatorTint(textColor.opacity(0.3))
            }
            .listStyle(.plain)
            .background(Color.clear)
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(false)
    }
}
