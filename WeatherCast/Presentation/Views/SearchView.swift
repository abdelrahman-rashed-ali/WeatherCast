import SwiftUI

struct SearchView: View {
    @EnvironmentObject var viewModel: WeatherViewModel
    @Environment(\.presentationMode) private var presentationMode
    @State private var searchText = ""

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                searchBar
                    .padding(.horizontal)
                    .padding(.top, 8)

                if !viewModel.searchResults.isEmpty && !searchText.isEmpty {
                    searchResultsList
                } else {
                    savedLocationsList
                }
            }
            .navigationTitle("Weather")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { presentationMode.wrappedValue.dismiss() }
                }
            }
        }
    }


    private var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass").foregroundColor(.gray)
            TextField("Search for a city", text: $searchText)
                .disableAutocorrection(true)
                .onChange(of: searchText) { viewModel.searchCities(query: $0) }
            if !searchText.isEmpty {
                Button {
                    searchText = ""
                    viewModel.searchResults = []
                } label: {
                    Image(systemName: "xmark.circle.fill").foregroundColor(.gray)
                }
            }
        }
        .padding(10)
        .background(Color(.systemGray6))
        .cornerRadius(10)
    }

    // MARK: - Search Results

    private var searchResultsList: some View {
        List(viewModel.searchResults) { result in
            Button {
                viewModel.selectCity(result)
                searchText = ""
                viewModel.searchResults = []
                presentationMode.wrappedValue.dismiss()
            } label: {
                VStack(alignment: .leading, spacing: 2) {
                    Text(result.name)
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.primary)
                    Text("\(result.region), \(result.country)")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                }
            }
        }
        .listStyle(.plain)
    }


    @ViewBuilder
    private var savedLocationsList: some View {
        if !viewModel.savedLocations.isEmpty {
            VStack(alignment: .leading, spacing: 0) {
                Text("SAVED LOCATIONS")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
                    .padding(.top, 20)
                    .padding(.bottom, 8)

                List {
                    ForEach(viewModel.savedLocations) { location in
                        Button {
                            viewModel.fetchWeather(for: "\(location.lat),\(location.lon)")
                            presentationMode.wrappedValue.dismiss()
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(location.name)
                                        .font(.system(size: 16, weight: .medium))
                                        .foregroundColor(.primary)
                                    Text("\(location.region), \(location.country)")
                                        .font(.system(size: 13))
                                        .foregroundColor(.secondary)
                                }
                                Spacer()
                                Image(systemName: "chevron.right").foregroundColor(.secondary)
                            }
                        }
                    }
                    .onDelete { viewModel.removeLocation(at: $0) }
                }
                .listStyle(.plain)
            }
        } else {
            Spacer()
            VStack(spacing: 12) {
                Image(systemName: "mappin.slash")
                    .font(.system(size: 40))
                    .foregroundColor(.secondary)
                Text("Search for a city to see its weather")
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(.top, 80)
            Spacer()
        }
    }
}
