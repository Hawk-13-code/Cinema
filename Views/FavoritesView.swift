import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject private var favorites: FavoritesViewModel
    private var movies: [Movie] { favorites.getFavorites(from: MovieData.movies) }
    private let columns = [GridItem(.adaptive(minimum: 140), spacing: 14, alignment: .top)]

    var body: some View {
        NavigationStack {
            Group {
                if movies.isEmpty {
                    VStack(spacing: 14) {
                        Image(systemName: "heart.circle").font(.system(size: 62, weight: .ultraLight)).foregroundStyle(Color(red: 0.90, green: 0.04, blue: 0.08))
                        Text("Ваш список ждёт кино").font(.title2.bold()).foregroundStyle(.white)
                        Text("Сохраняйте фильмы, чтобы вернуться к ним позже.").font(.subheadline).foregroundStyle(.white.opacity(0.55)).multilineTextAlignment(.center).frame(maxWidth: 280)
                    }.frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    ScrollView { LazyVGrid(columns: columns, alignment: .leading, spacing: 22) {
                        ForEach(movies) { movie in NavigationLink { MovieDetailView(movie: movie) } label: { MovieCard(movie: movie) { favorites.toggleFavorite(movie) } }.buttonStyle(.plain) }
                    }.padding(.horizontal, 18).padding(.top, 12) }
                }
            }
            .background(Color(red: 0.031, green: 0.031, blue: 0.031).ignoresSafeArea())
            .navigationTitle("Мой список").navigationBarTitleDisplayMode(.large)
        }
    }
}
