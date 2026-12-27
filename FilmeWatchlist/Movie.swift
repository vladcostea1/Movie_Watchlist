import Foundation

struct Movie: Identifiable, Codable, Equatable {
    var id = UUID()
    var title: String
    var year: Int
    var genre: String
    var watched: Bool = false
    var rating: Int = 0 // 0 = not rated, 1...5 stars
}
