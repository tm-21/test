import SwiftUI

@main
struct BikeParkApp: App {
    @StateObject private var viewModel = BikeParkViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
        }
    }
}
