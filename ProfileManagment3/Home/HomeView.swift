import SwiftUI

struct HomeView: View {

    @State private var viewModel: HomeViewModel

    init(router: AppRouter) {
        _viewModel = State(initialValue: HomeViewModel(router: router))
    }

    var body: some View {

        VStack(spacing: 30) {

            Spacer()

            Text(AppStrings.profileManagement)
                .font(.title2)
                .fontWeight(.semibold)

            Button {
                viewModel.goToProfile()
            } label: {
                Text(AppStrings.goToProfile)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        LinearGradient(
                            colors: [Color.blue, Color.blue.opacity(0.7)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .padding(.horizontal)

            Spacer()
        }
        .navigationTitle(AppStrings.homeTitle)
        .navigationBarTitleDisplayMode(.inline)
    }
}
