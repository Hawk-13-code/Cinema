import SwiftUI
import UIKit

struct MoviePoster: View {
    let movie: Movie
    var height: CGFloat = 210

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Group {
                if UIImage(named: movie.posterAsset) != nil {
                    Image(movie.posterAsset)
                        .resizable()
                        .aspectRatio(2.0 / 3.0, contentMode: .fill)
                } else {
                    posterArt
                }
            }
            LinearGradient(colors: [.clear, .black.opacity(0.08), .black.opacity(0.8)], startPoint: .center, endPoint: .bottom)
            if UIImage(named: movie.posterAsset) == nil {
                VStack(alignment: .leading, spacing: 5) {
                    Spacer()
                    Text(String(movie.year)).font(.caption.bold()).foregroundStyle(.white.opacity(0.7))
                    Text(movie.title.uppercased()).font(.system(size: 17, weight: .black, design: .rounded)).foregroundStyle(.white).lineLimit(3).minimumScaleFactor(0.8)
                }.padding(12)
            }
        }
        .frame(width: height * 2 / 3, height: height)
        .clipped()
        .clipShape(RoundedRectangle(cornerRadius: 13, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 13).stroke(.white.opacity(0.08), lineWidth: 1))
    }

    private var posterArt: some View {
        let n = abs(movie.id.hashValue) % 8
        let palettes: [[Color]] = [[Color(red: 0.02, green: 0.12, blue: 0.23), .cyan], [.purple, .black], [Color(red: 0.68, green: 0.28, blue: 0.08), .black], [.orange, .red], [.green, .black], [.teal, .black], [.brown, .black], [.blue, .black]]
        return ZStack {
            LinearGradient(colors: palettes[n], startPoint: .topLeading, endPoint: .bottomTrailing)
            Circle().fill(.white.opacity(0.12)).frame(width: height * 0.72).blur(radius: 2).offset(x: height * 0.24, y: -height * 0.18)
            Image(systemName: ["sparkles", "eye", "sun.max.fill", "flame.fill", "leaf.fill", "circle.hexagongrid.fill", "figure.walk", "bolt.fill"][n])
                .font(.system(size: height * 0.38, weight: .ultraLight)).foregroundStyle(.white.opacity(0.48)).offset(y: -height * 0.08)
        }
    }
}


