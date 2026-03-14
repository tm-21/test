import CoreLocation
import Foundation

struct OverpassService {
    static let endpoint = URL(string: "https://overpass-api.de/api/interpreter")!
    static let defaultRadius = 500

    func fetchBikeParking(near location: CLLocation, radiusMeters: Int = defaultRadius) async throws -> [BikeParkingSpot] {
        let lat = location.coordinate.latitude
        let lon = location.coordinate.longitude
        let query = "[out:json];node[amenity=bicycle_parking](around:\(radiusMeters),\(lat),\(lon));out;"

        var request = URLRequest(url: Self.endpoint)
        request.httpMethod = "POST"
        request.timeoutInterval = 15
        let bodyString = "data=" + query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!
        request.httpBody = bodyString.data(using: .utf8)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")

        let (data, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }

        let decoded = try JSONDecoder().decode(OverpassResponse.self, from: data)
        return decoded.elements.map { element in
            let spotLocation = CLLocation(latitude: element.lat, longitude: element.lon)
            return BikeParkingSpot(
                id: element.id,
                coordinate: spotLocation.coordinate,
                name: element.tags?["name"],
                capacity: element.tags?["capacity"].flatMap(Int.init),
                covered: element.tags?["covered"] == "yes",
                parkingType: element.tags?["bicycle_parking"],
                distance: location.distance(from: spotLocation)
            )
        }
    }
}
