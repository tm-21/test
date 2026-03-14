import SwiftUI

struct ContentView: View {
    @EnvironmentObject var viewModel: BikeParkViewModel

    var body: some View {
        TabView(selection: $viewModel.selectedTab) {
            ParkingListView()
                .tabItem {
                    Label("一覧", systemImage: "list.bullet")
                }
                .tag(BikeParkViewModel.Tab.list)

            ParkingMapView()
                .tabItem {
                    Label("地図", systemImage: "map")
                }
                .tag(BikeParkViewModel.Tab.map)
        }
        .onAppear {
            viewModel.requestLocation()
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(BikeParkViewModel.preview)
}
