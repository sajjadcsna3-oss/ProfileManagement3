import SwiftUI

struct SplashView: View {

    @StateObject private var viewModel: SplashViewModel

    init(viewModel: SplashViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        VStack {
            Spacer()

            Image(systemName: Core.Images.splashIcon)
                .font(.system(size: 70))
                .foregroundColor(.blue)

            Spacer()
        }
        .onAppear {
            viewModel.onAppear()
        }
    }
}
