import SwiftUI

struct ContentView: View {
    @EnvironmentObject var viewModel: WeatherViewModel

    var body: some View {
        NavigationView {
            WeatherMainView()
        }
    }
}
