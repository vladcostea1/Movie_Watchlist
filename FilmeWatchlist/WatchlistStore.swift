import Foundation

@MainActor
final class WatchlistStore: ObservableObject {
    @Published var movies: [Movie] = [] {
        didSet { save() }
    }

    private let key = "filme.watchlist"

    init() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([Movie].self, from: data) {
            movies = decoded
        } else {
            movies = [
                Movie(title: "True Detective", year: 2014, genre: "Crime"),
                Movie(title: "Interstellar", year: 2014, genre: "Sci-Fi"),
                Movie(title: "The Dark Knight", year: 2008, genre: "Action")
            ]
        }
    }

    var watchedCount: Int { movies.filter(\.watched).count }

    func add(_ movie: Movie) { movies.append(movie) }

    func delete(at offsets: IndexSet) { movies.remove(atOffsets: offsets) }

    func toggleWatched(_ movie: Movie) {
        guard let index = movies.firstIndex(of: movie) else { return }
        movies[index].watched.toggle()
    }

    private func save() {
        if let data = try? JSONEncoder().encode(movies) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
}
