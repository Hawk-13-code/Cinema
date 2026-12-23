import SwiftUI

@main
struct CinemaApp: App {
 @StateObject private var favorites = FavoritesViewModel()
 var body: some Scene {
  WindowGroup {
   TabView {
    HomeView().tabItem { Label("Афиша", systemImage: "film") }
    SearchView().tabItem { Label("Поиск", systemImage: "magnifyingglass") }
    FavoritesView().tabItem { Label("Избранное", systemImage: "heart.fill") }
   }.environmentObject(favorites).tint(.orange).preferredColorScheme(.dark)
  }
 }
}
