import SwiftUI

struct ProfileView: View {

    @State private var viewModel: ProfileViewModel

    init(viewModel: ProfileViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {

        ScrollView {

            VStack(spacing: 24) {

                ZStack {
                    Circle()
                        .fill(Color.gray.opacity(0.2))
                        .frame(width: 120, height: 120)

                    if let image = viewModel.image {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 120, height: 120)
                            .clipShape(Circle())
                    } else {
                        Image(Core.Images.splashIcon)
                            .font(.system(size: 40))
                            .foregroundColor(.gray)
                    }
                }
                .padding(.top, 20)

                VStack(spacing: 14) {

                    profileRow(title: AppStrings.fullNamePlaceholder,
                               value: viewModel.fullName)

                    profileRow(title: AppStrings.emailPlaceholder,
                               value: viewModel.email)

                    profileRow(title: AppStrings.phonePlaceholder,
                               value: viewModel.phone)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.gray.opacity(0.1))
                )
                .padding(.horizontal)

                Button {
                    viewModel.editTapped()
                } label: {
                    Text(AppStrings.editProfileTitle)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [Color.blue,
                                         Color.blue.opacity(0.7)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .foregroundColor(.white)
                        .cornerRadius(14)
                }
                .padding(.horizontal)

                Spacer()
            }
        }
        .navigationTitle(AppStrings.profileTitle)
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)

        .onAppear {
            viewModel.onAppear()
        }
    }

    private func profileRow(title: String,
                            value: String) -> some View {

        HStack {
            Text(title)
                .foregroundColor(.gray)

            Spacer()

            Text(value.isEmpty ? "-" : value)
                .fontWeight(.medium)
        }
    }
}
