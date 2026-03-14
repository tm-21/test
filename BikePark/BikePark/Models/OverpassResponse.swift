import Foundation

struct OverpassResponse: Decodable {
    let elements: [OverpassElement]
}

struct OverpassElement: Decodable {
    let id: Int
    let lat: Double
    let lon: Double
    let tags: [String: String]?
}
