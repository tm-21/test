import MapKit
import SwiftUI

struct ParkingMapView: View {
    @EnvironmentObject var viewModel: BikeParkViewModel

    var body: some View {
        Map {
            UserAnnotation()
            ForEach(viewModel.spots) { spot in
                Marker(
                    spot.displayName,
                    systemImage: "bicycle",
                    coordinate: spot.coordinate
                )
                .tint(.green)
            }
        }
        .mapStyle(.standard)
        .navigationTitle("地図")
    }
}

#Preview {
    ParkingMapView()
        .environmentObject(BikeParkViewModel.preview)
}
