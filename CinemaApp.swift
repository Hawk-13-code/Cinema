import SwiftUI

@main
struct CinemaApp: App {
 @StateObject private var favorites = FavoritesViewModel()
 var body: some Scene {
  WindowGroup {
   TabView {
    HomeView().tabItem { Label("Афиша", systemImage: "film").accessibilityIdentifier("tab.home") }
    SearchView().tabItem { Label("Поиск", systemImage: "magnifyingglass").accessibilityIdentifier("tab.search") }
    FavoritesView().tabItem { Label("Избранное", systemImage: "heart.fill").accessibilityIdentifier("tab.favorites") }
   }.environmentObject(favorites).tint(.orange).preferredColorScheme(.dark)
  }
 }
}
