import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var favorites: FavoritesViewModel
    private let movies = MovieData.movies
    private var featured: Movie { MovieData.movies.first(where: { $0.id == "3" }) ?? MovieData.movies[0] }

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 26) {
                    HStack { Text("CINEMA").font(.system(size: 24, weight: .black, design: .rounded)).tracking(2).foregroundStyle(Color(red: 0.90, green: 0.04, blue: 0.08)); Spacer(); Image(systemName: "person.crop.circle").font(.title2).foregroundStyle(.white.opacity(0.8)) }
                        .padding(.top, 10)
                    Text("Смотрите\nлучшее кино").font(.system(size: 34, weight: .black, design: .rounded)).foregroundStyle(.white).lineSpacing(-3).accessibilityIdentifier("home.title")
                    featuredBanner
                    movieRail("Популярное", movies)
                    movieRail("Фантастика", movies.filter { $0.genre == "Фантастика" })
                    movieRail("Высокий рейтинг", movies.filter { $0.rating >= 8.5 }.sorted { $0.rating > $1.rating })
                }.padding(.bottom, 30)
            }
            .padding(.horizontal, 18)
            .background(Color(red: 0.031, green: 0.031, blue: 0.031).ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    private var featuredBanner: some View {
        ZStack(alignment: .bottomLeading) {
            MoviePoster(movie: featured, height: 440).frame(maxWidth: .infinity).clipped()
            LinearGradient(colors: [.clear, .black.opacity(0.32), .black], startPoint: .center, endPoint: .bottom)
            VStack(alignment: .leading, spacing: 12) {
                Text("ВЫБОР CINEMA").font(.caption2.weight(.black)).tracking(1.4).foregroundStyle(.white.opacity(0.82))
                Text(featured.title).font(.system(size: 27, weight: .black, design: .rounded)).foregroundStyle(.white)
                Text(featured.description).font(.subheadline).foregroundStyle(.white.opacity(0.76)).lineLimit(2)
                HStack(spacing: 12) {
                    Label(String(format: "%.1f", featured.rating), systemImage: "star.fill").foregroundStyle(Color(red: 1, green: 0.78, blue: 0.25))
                    Text(String(featured.year)).foregroundStyle(.white.opacity(0.76))
                }.font(.caption.bold())
                HStack(spacing: 10) {
                    NavigationLink { MovieDetailView(movie: featured) } label: { Label("Подробнее", systemImage: "play.fill").font(.subheadline.bold()).foregroundStyle(.black).padding(.horizontal, 18).padding(.vertical, 11).background(.white, in: Capsule()) }.accessibilityIdentifier("home.featured.details")
                    Button { withAnimation(.spring(response: 0.3)) { favorites.toggleFavorite(featured) } } label: { Image(systemName: favorites.isFavorite(featured) ? "heart.fill" : "heart").font(.headline).foregroundStyle(.white).frame(width: 42, height: 42).background(.white.opacity(0.18), in: Circle()) }.accessibilityIdentifier("favorite.toggle.\(featured.id)").accessibilityValue(favorites.isFavorite(featured) ? "Избранное" : "Не в избранном")
                }
            }.padding(18)
        }
        .frame(height: 440)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }

    private func movieRail(_ title: String, _ items: [Movie]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title).font(.title3.bold()).foregroundStyle(.white)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 13) {
                    ForEach(items) { movie in NavigationLink { MovieDetailView(movie: movie) } label: { MovieCard(movie: movie) { favorites.toggleFavorite(movie) } }.buttonStyle(.plain) }
                }
            }.padding(.trailing, 2)
        }
    }
}

