# WeatherCast App - SwiftUI Project

## Setup Instructions

### 1. Add Your API Key
Open `WeatherViewModel.swift` and replace `YOUR_API_KEY_HERE` with your WeatherAPI.com key:
```swift
private let apiKey = "YOUR_API_KEY_HERE"
```
Get a free key at: https://www.weatherapi.com/signup.aspx

### 2. Add Background Images (Optional)
In Assets.xcassets, add two images:
- `morning_bg` — a daytime sky photo
- `evening_bg` — a nighttime/sunset sky photo

If not added, the app uses gradient backgrounds automatically.

### 3. Open in Xcode
Double-click `WeatherCast.xcodeproj` to open in Xcode 13+.

---

## Features Implemented (from lectures)
- **@State / @StateObject / @ObservableObject** — WeatherViewModel
- **@EnvironmentObject** — passed from App to all views
- **List** — 3-day forecast + hourly list
- **NavigationStack** — screen navigation
- **NavigationLink** — tap forecast row → hourly screen
- **AsyncImage** — weather condition icons
- **Identifiable** — ForecastDay, Hour, SearchResult all conform
- **Dynamic background** — morning (5AM–6PM) vs evening (6PM–5AM)
- **Search** — city search via WeatherAPI search endpoint
- **Saved Locations** — add/delete locations with List swipe-to-delete
- **Hourly Screen** — shows hours from "Now" onward

## Project Structure
- `WeatherCastApp.swift` — App entry point, creates @StateObject ViewModel
- `ContentView.swift` — Root view
- `WeatherMainView.swift` — First screen (top/middle/bottom layout)
- `HourlyView.swift` — Second screen (hourly forecast)
- `SearchView.swift` — Search + saved locations
- `WeatherViewModel.swift` — Business logic, API calls
- `WeatherModels.swift` — Codable data models
