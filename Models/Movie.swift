import Foundation

struct Movie: Identifiable, Hashable {
    let id: String
    let title: String
    let year: Int
    let genre: String
    let duration: Int
    let rating: Double
    let description: String
    let director: String
    let posterAsset: String
}