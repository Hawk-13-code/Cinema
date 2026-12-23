import SwiftUI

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
    }
}

