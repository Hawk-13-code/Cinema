import SwiftUI
import UIKit

struct MovieDetailView: View {
    let movie: Movie
    @EnvironmentObject private var favorites: FavoritesViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                ZStack(alignment: .bottomLeading) {
                    MoviePoster(movie: movie, height: 500).frame(maxWidth: .infinity).clipped()
                    LinearGradient(colors: [.clear, .black.opacity(0.35), Color(red: 0.031, green: 0.031, blue: 0.031)], startPoint: .center, endPoint: .bottom)
                    Text(movie.title).font(.system(size: 34, weight: .black, design: .rounded)).foregroundStyle(.white).padding(20).accessibilityIdentifier("movie.detail.title")
                }.frame(height: 500).clipped()
                HStack(spacing: 10) {
                    Text(String(movie.year))
                    Text("·")
                    Text(movie.genre)
                    Text("·")
                    Text("\(movie.duration) мин")
                }.font(.subheadline.weight(.medium)).foregroundStyle(.white.opacity(0.65))
                Label(String(format: "%.1f / 10", movie.rating), systemImage: "star.fill").font(.headline).foregroundStyle(Color(red: 1, green: 0.78, blue: 0.25))
                Button { withAnimation(.spring(response: 0.3)) { favorites.toggleFavorite(movie) } } label: {
                    Label(favorites.isFavorite(movie) ? "В моём списке" : "Добавить в мой список", systemImage: favorites.isFavorite(movie) ? "checkmark" : "plus")
                        .font(.subheadline.bold()).foregroundStyle(.white).frame(maxWidth: .infinity).padding(.vertical, 14)
                        .background(Color(red: 0.90, green: 0.04, blue: 0.08), in: RoundedRectangle(cornerRadius: 12))
                }.accessibilityIdentifier("favorite.toggle.\(movie.id)").accessibilityValue(favorites.isFavorite(movie) ? "Избранное" : "Не в избранном")
                VStack(alignment: .leading, spacing: 8) {
                    Text("О фильме").font(.title3.bold()).foregroundStyle(.white)
                    Text(movie.description).font(.body).foregroundStyle(.white.opacity(0.72)).lineSpacing(5)
                }
                HStack(spacing: 5) { Text("Режиссёр:").foregroundStyle(.white.opacity(0.5)); Text(movie.director).foregroundStyle(.white.opacity(0.82)) }.font(.subheadline)
            }.padding(.bottom, 28)
        }
        .background(Color(red: 0.031, green: 0.031, blue: 0.031))
        .ignoresSafeArea(edges: .top)
        .toolbar { ToolbarItem(placement: .navigationBarTrailing) { Button { dismiss() } label: { Image(systemName: "xmark").font(.caption.bold()).foregroundStyle(.white).padding(9).background(.black.opacity(0.55), in: Circle()) } } }
        .toolbar(.hidden, for: .navigationBar)
        .background(InteractivePopGestureEnabler().allowsHitTesting(false))
    }
}

private struct InteractivePopGestureEnabler: UIViewControllerRepresentable {
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    func makeUIViewController(context: Context) -> NavigationControllerAccessor {
        let controller = NavigationControllerAccessor()
        controller.onNavigationController = { navigationController in
            context.coordinator.enablePopGesture(on: navigationController)
        }
        return controller
    }

    func updateUIViewController(_ controller: NavigationControllerAccessor, context: Context) {
        if let navigationController = controller.navigationController {
            context.coordinator.enablePopGesture(on: navigationController)
        }
    }

    static func dismantleUIViewController(_ controller: NavigationControllerAccessor, coordinator: Coordinator) {
        coordinator.restorePopGesture()
    }

    final class Coordinator: NSObject, UIGestureRecognizerDelegate {
        weak var navigationController: UINavigationController?
        private var originalDelegate: UIGestureRecognizerDelegate?
        private var originalIsEnabled = false

        func enablePopGesture(on navigationController: UINavigationController) {
            self.navigationController = navigationController
            guard let popGesture = navigationController.interactivePopGestureRecognizer else { return }
            if popGesture.delegate !== self {
                originalDelegate = popGesture.delegate
                originalIsEnabled = popGesture.isEnabled
                popGesture.delegate = self
            }
            popGesture.isEnabled = true
        }

        func restorePopGesture() {
            guard let popGesture = navigationController?.interactivePopGestureRecognizer,
                  popGesture.delegate === self else { return }
            popGesture.delegate = originalDelegate
            popGesture.isEnabled = originalIsEnabled
            originalDelegate = nil
        }

        func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
            guard (navigationController?.viewControllers.count ?? 0) > 1 else { return false }
            return originalDelegate?.gestureRecognizerShouldBegin?(gestureRecognizer) ?? true
        }

        override func responds(to selector: Selector!) -> Bool {
            super.responds(to: selector) || (originalDelegate?.responds(to: selector) ?? false)
        }

        override func forwardingTarget(for selector: Selector!) -> Any? {
            if originalDelegate?.responds(to: selector) == true {
                return originalDelegate
            }
            return super.forwardingTarget(for: selector)
        }
    }

    final class NavigationControllerAccessor: UIViewController {
        var onNavigationController: ((UINavigationController) -> Void)?

        override func viewDidAppear(_ animated: Bool) {
            super.viewDidAppear(animated)
            if let navigationController {
                onNavigationController?(navigationController)
            }
        }
    }
}


