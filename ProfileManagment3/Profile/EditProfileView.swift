import SwiftUI
import PhotosUI
import UIKit

struct EditProfileView: View {

    @ObservedObject var viewModel: EditProfileViewModel

    @State private var selectedItem: PhotosPickerItem?
    @State private var selectedImage: UIImage?
    @State private var showCropper = false
    @State private var showCamera = false

    var body: some View {

        ScrollView {
            VStack(spacing: 20) {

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
                        Image(Core.Images.profilePlaceholder)
                            .font(.system(size: 40))
                            .foregroundColor(.gray)
                    }
                }

                HStack(spacing: 12) {

                    PhotosPicker(
                        selection: $selectedItem,
                        matching: .images
                    ) {
                        Text(AppStrings.chooseFromGallery)
                            .font(.system(size: 13))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(Color.blue.opacity(0.1))
                            .cornerRadius(10)
                    }

                    Button {
                        showCamera = true
                    } label: {
                        Text(AppStrings.takePhoto)
                            .font(.system(size: 13))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(Color.blue.opacity(0.1))
                            .cornerRadius(10)
                    }
                }
                TextField(AppStrings.fullNameLabel, text: $viewModel.fullName)
                    .textFieldStyle(.roundedBorder)

                TextField(AppStrings.emailLabel, text: $viewModel.email)
                    .textFieldStyle(.roundedBorder)

                TextField(AppStrings.phoneLabel, text: $viewModel.phone)
                    .textFieldStyle(.roundedBorder)

                Button(AppStrings.save) {
                    viewModel.save()
                }
                .buttonStyle(.borderedProminent)

                Button(AppStrings.cancel) {
                    viewModel.router.back()
                }
                .foregroundColor(.red)
            }
            .padding()
        }
        .navigationTitle(AppStrings.editProfileTitle)
        .navigationBarTitleDisplayMode(.inline)

        .navigationBarBackButtonHidden(true)

        .onChange(of: selectedItem) { newItem in
            loadImage(from: newItem)
        }

        .sheet(isPresented: $showCamera) {
            CameraPicker { image in
                selectedImage = image
                showCropper = true
            }
        }

        .sheet(isPresented: $showCropper) {
            if let image = selectedImage {
                ImageCropperView(
                    image: image,
                    onCropped: { croppedImage in
                        viewModel.image = croppedImage
                        showCropper = false
                    },
                    onCancel: {
                        showCropper = false
                    }
                )
            }
        }
    }

    private func loadImage(from item: PhotosPickerItem?) {

        guard let item else { return }

        Task {
            if let data = try? await item.loadTransferable(type: Data.self),
               let uiImage = UIImage(data: data) {

                await MainActor.run {
                    selectedImage = uiImage
                    showCropper = true
                }
            }
        }
    }
}
