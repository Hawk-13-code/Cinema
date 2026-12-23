import SwiftUI

struct MovieCard: View {
    let movie: Movie
    let onFavoriteTap: () -> Void
    @EnvironmentObject private var favorites: FavoritesViewModel

    init(movie: Movie, onFavoriteTap: @escaping () -> Void) {
        self.movie = movie
        self.onFavoriteTap = onFavoriteTap
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .topTrailing) {
                MoviePoster(movie: movie, height: 210)
                    .frame(width: 140)
                Button(action: onFavoriteTap) {
                    Image(systemName: favorites.isFavorite(movie) ? "heart.fill" : "heart")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(favorites.isFavorite(movie) ? .white : .white)
                        .frame(width: 34, height: 34)
                        .background(favorites.isFavorite(movie) ? Color(red: 0.90, green: 0.04, blue: 0.08) : .black.opacity(0.7), in: Circle())
                }
                .buttonStyle(.plain)
                .padding(8)
                .accessibilityLabel(favorites.isFavorite(movie) ? "Удалить из избранного" : "Добавить в избранное")
                .accessibilityIdentifier("favorite.toggle.\(movie.id)")
                .accessibilityValue(favorites.isFavorite(movie) ? "Избранное" : "Не в избранном")
            }
            Text(movie.title).font(.subheadline.bold()).foregroundStyle(.white).lineLimit(1)
            HStack(spacing: 8) {
                Text(String(movie.year)).foregroundStyle(.white.opacity(0.55))
                Label(String(format: "%.1f", movie.rating), systemImage: "star.fill").foregroundStyle(Color(red: 1, green: 0.78, blue: 0.25))
            }.font(.caption2.weight(.semibold))
        }
        .frame(width: 140, alignment: .leading)
        .contentShape(Rectangle())
        .scaleEffect(1)
        .accessibilityIdentifier("movie.card.\(movie.id)")
    }
}
