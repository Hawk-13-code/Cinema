import SwiftUI

struct SearchView: View {
    @EnvironmentObject private var favorites: FavoritesViewModel
    @State private var query = ""
    @FocusState private var searchFocused: Bool
    private var results: [Movie] {
        let term = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !term.isEmpty else { return MovieData.movies }
        return MovieData.movies.filter { $0.title.localizedCaseInsensitiveContains(term) }
    }
    private let columns = [GridItem(.adaptive(minimum: 140), spacing: 14, alignment: .top)]

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                HStack(spacing: 10) {
                    Image(systemName: "magnifyingglass").foregroundStyle(searchFocused ? Color(red: 0.90, green: 0.04, blue: 0.08) : .white.opacity(0.5))
                    TextField("Фильмы и истории", text: $query).focused($searchFocused).tint(Color(red: 0.90, green: 0.04, blue: 0.08)).foregroundStyle(.white).autocorrectionDisabled().accessibilityIdentifier("search.field")
                    if !query.isEmpty { Button { query = "" } label: { Image(systemName: "xmark.circle.fill").foregroundStyle(.white.opacity(0.45)) }.buttonStyle(.plain) }
                    if searchFocused {
                        Button { searchFocused = false } label: {
                            Image(systemName: "xmark")
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.white.opacity(0.7))
                                .frame(width: 28, height: 28)
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("Скрыть клавиатуру")
                        .accessibilityIdentifier("search.dismissKeyboard")
                    }
                }.padding(14).background(Color(red: 0.09, green: 0.09, blue: 0.09), in: RoundedRectangle(cornerRadius: 12)).overlay(RoundedRectangle(cornerRadius: 12).stroke(searchFocused ? Color(red: 0.90, green: 0.04, blue: 0.08) : .white.opacity(0.08), lineWidth: 1)).padding(.horizontal, 18).padding(.top, 8)
                if results.isEmpty {
                    VStack(spacing: 12) { Image(systemName: "film").font(.system(size: 42, weight: .ultraLight)).foregroundStyle(.white.opacity(0.35)); Text("Ничего не найдено").font(.headline).foregroundStyle(.white.opacity(0.75)); Text("Попробуйте другое название").font(.subheadline).foregroundStyle(.white.opacity(0.45)) }.frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    ScrollView { LazyVGrid(columns: columns, alignment: .leading, spacing: 22) {
                        ForEach(results) { movie in NavigationLink { MovieDetailView(movie: movie) } label: { MovieCard(movie: movie) { favorites.toggleFavorite(movie) } }.buttonStyle(.plain) }
                    }.padding(.horizontal, 18).padding(.top, 18) }
                }
            }
            .background(Color(red: 0.031, green: 0.031, blue: 0.031).ignoresSafeArea())
            .navigationTitle("Поиск").navigationBarTitleDisplayMode(.large)
        }
    }
}
