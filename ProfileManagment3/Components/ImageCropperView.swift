import SwiftUI
import UIKit
import Mantis

struct ImageCropperView: UIViewControllerRepresentable {
    let image: UIImage
    let onCropped: (UIImage) -> Void
    let onCancel: () -> Void

    func makeUIViewController(context: Context) -> UIViewController {
        var config = Mantis.Config()
        config.cropShapeType = .circle(maskOnly: false)

        let vc = Mantis.cropViewController(image: image, config: config)
        vc.delegate = context.coordinator
        return vc
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(onCropped: onCropped, onCancel: onCancel)
    }

    final class Coordinator: NSObject, CropViewControllerDelegate {
        let onCropped: (UIImage) -> Void
        let onCancel: () -> Void

        init(onCropped: @escaping (UIImage) -> Void, onCancel: @escaping () -> Void) {
            self.onCropped = onCropped
            self.onCancel = onCancel
        }

        func cropViewControllerDidCrop(_ cropViewController: CropViewController,
                                       cropped: UIImage,
                                       transformation: Transformation,
                                       cropInfo: CropInfo) {
            onCropped(cropped)
        }

        func cropViewControllerDidCancel(_ cropViewController: CropViewController, original: UIImage) {
            onCancel()
        }

        func cropViewControllerDidFailToCrop(_ cropViewController: CropViewController, original: UIImage) {
            onCancel()
        }

        func cropViewControllerDidBeginResize(_ cropViewController: CropViewController) {}
        func cropViewControllerDidEndResize(_ cropViewController: CropViewController,
                                            original: UIImage,
                                            cropInfo: CropInfo) {}
    }
}
