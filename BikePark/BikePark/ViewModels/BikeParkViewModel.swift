import CoreLocation
import Foundation

@MainActor
final class BikeParkViewModel: ObservableObject {
    enum Tab { case list, map }

    enum LoadState {
        case idle
        case loading
        case loaded
        case failed(String)
    }

    @Published var spots: [BikeParkingSpot] = []
    @Published var loadState: LoadState = .idle
    @Published var selectedTab: Tab = .list

    let locationService = LocationService()
    private let overpassService = OverpassService()
    private var observationTask: Task<Void, Never>?

    init() {
        startObservingLocation()
    }

    deinit {
        observationTask?.cancel()
    }

    func requestLocation() {
        locationService.requestLocation()
    }

    func refresh() {
        if let location = locationService.currentLocation {
            Task { await fetchSpots(near: location) }
        } else {
            locationService.requestLocation()
        }
    }

    private func startObservingLocation() {
        observationTask = Task {
            for await location in locationService.$currentLocation.values {
                guard let location else { continue }
                await fetchSpots(near: location)
            }
        }
    }

    private func fetchSpots(near location: CLLocation) async {
        loadState = .loading
        do {
            let fetched = try await overpassService.fetchBikeParking(near: location)
            spots = fetched.sorted { ($0.distance ?? .infinity) < ($1.distance ?? .infinity) }
            loadState = .loaded
        } catch {
            loadState = .failed(error.localizedDescription)
        }
    }
}

// MARK: - Preview helper
extension BikeParkViewModel {
    static var preview: BikeParkViewModel {
        let vm = BikeParkViewModel()
        vm.spots = [
            BikeParkingSpot(
                id: 1,
                coordinate: .init(latitude: 35.6812, longitude: 139.7671),
                name: "東京駅前駐輪場",
                capacity: 30,
                covered: true,
                parkingType: "stands",
                distance: 85
            ),
            BikeParkingSpot(
                id: 2,
                coordinate: .init(latitude: 35.6820, longitude: 139.7680),
                name: nil,
                capacity: 10,
                covered: false,
                parkingType: "wall_loops",
                distance: 210
            ),
            BikeParkingSpot(
                id: 3,
                coordinate: .init(latitude: 35.6800, longitude: 139.7660),
                name: "丸の内駐輪スペース",
                capacity: nil,
                covered: false,
                parkingType: nil,
                distance: 430
            ),
        ]
        vm.loadState = .loaded
        return vm
    }
}
