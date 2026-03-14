import CoreLocation

struct BikeParkingSpot: Identifiable {
    let id: Int
    let coordinate: CLLocationCoordinate2D
    let name: String?
    let capacity: Int?
    let covered: Bool
    let parkingType: String?
    var distance: Double?

    var displayName: String {
        name ?? String(format: "%.5f, %.5f", coordinate.latitude, coordinate.longitude)
    }

    var formattedDistance: String {
        guard let d = distance else { return "—" }
        if d < 1000 {
            return String(format: "%.0f m", d)
        } else {
            return String(format: "%.1f km", d / 1000)
        }
    }
}
