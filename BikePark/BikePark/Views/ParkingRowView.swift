import SwiftUI

struct ParkingRowView: View {
    let spot: BikeParkingSpot

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .top) {
                Image(systemName: "bicycle")
                    .foregroundStyle(.green)
                    .frame(width: 20)
                Text(spot.displayName)
                    .font(.headline)
                    .lineLimit(2)
                Spacer()
                Text(spot.formattedDistance)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.blue)
            }

            HStack(spacing: 12) {
                if let capacity = spot.capacity {
                    Label("\(capacity)台", systemImage: "number.circle")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                if spot.covered {
                    Label("屋根あり", systemImage: "umbrella")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                if let type = spot.parkingType {
                    Label(localizedParkingType(type), systemImage: "tag")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding(.vertical, 4)
    }

    private func localizedParkingType(_ type: String) -> String {
        switch type {
        case "stands": return "スタンド式"
        case "wall_loops": return "壁かけ"
        case "shed": return "駐輪場"
        case "lockers": return "ロッカー"
        case "rack": return "ラック"
        default: return type
        }
    }
}

#Preview {
    List {
        ParkingRowView(spot: BikeParkingSpot(
            id: 1,
            coordinate: .init(latitude: 35.6812, longitude: 139.7671),
            name: "東京駅前駐輪場",
            capacity: 30,
            covered: true,
            parkingType: "stands",
            distance: 85
        ))
        ParkingRowView(spot: BikeParkingSpot(
            id: 2,
            coordinate: .init(latitude: 35.6820, longitude: 139.7680),
            name: nil,
            capacity: nil,
            covered: false,
            parkingType: nil,
            distance: 1250
        ))
    }
}
