import SwiftUI

struct ParkingListView: View {
    @EnvironmentObject var viewModel: BikeParkViewModel

    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.loadState {
                case .idle:
                    loadingView(message: "位置情報を取得中…")
                case .loading:
                    loadingView(message: "駐輪場を検索中…")
                case .failed(let message):
                    errorView(message: message)
                case .loaded:
                    if viewModel.spots.isEmpty {
                        emptyView()
                    } else {
                        List(viewModel.spots) { spot in
                            ParkingRowView(spot: spot)
                        }
                        .refreshable {
                            viewModel.refresh()
                        }
                    }
                }
            }
            .navigationTitle("近くの駐輪場")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        viewModel.refresh()
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                }
            }
        }
    }

    private func loadingView(message: String) -> some View {
        VStack(spacing: 16) {
            ProgressView()
                .scaleEffect(1.5)
            Text(message)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func errorView(message: String) -> some View {
        VStack(spacing: 16) {
            Image(systemName: "exclamationmark.triangle")
                .font(.system(size: 48))
                .foregroundStyle(.orange)
            Text(message)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Button("再試行") {
                viewModel.refresh()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func emptyView() -> some View {
        VStack(spacing: 16) {
            Image(systemName: "bicycle")
                .font(.system(size: 48))
                .foregroundStyle(.secondary)
            Text("近くに駐輪場が見つかりませんでした")
                .foregroundStyle(.secondary)
            Button("再検索") {
                viewModel.refresh()
            }
            .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    ParkingListView()
        .environmentObject(BikeParkViewModel.preview)
}
