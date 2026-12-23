import Foundation
import Combine

class FavoritesViewModel: ObservableObject {

    @Published var favoriteIDs: Set<String> = []

    private let storageKey = "favoriteMovies"

    init() {
        loadFavorites()
    }

    func isFavorite(_ movie: Movie) -> Bool {
        favoriteIDs.contains(movie.id)
    }

    func toggleFavorite(_ movie: Movie) {

        if favoriteIDs.contains(movie.id) {
            favoriteIDs.remove(movie.id)
        } else {
            favoriteIDs.insert(movie.id)
        }

        saveFavorites()
    }

    func getFavorites(from movies: [Movie]) -> [Movie] {
        movies.filter { favoriteIDs.contains($0.id) }
    }

    private func saveFavorites() {
        UserDefaults.standard.set(
            Array(favoriteIDs),
            forKey: storageKey
        )
    }

    private func loadFavorites() {
        let savedIDs = UserDefaults.standard.stringArray(
            forKey: storageKey
        ) ?? []

        favoriteIDs = Set(savedIDs)
    }
}