import SwiftUI

struct ContentView: View {
    @StateObject private var store = WatchlistStore()
    @State private var showingAdd = false
    @State private var search = ""

    var filtered: [Movie] {
        search.isEmpty ? store.movies
            : store.movies.filter { $0.title.localizedCaseInsensitiveContains(search) }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Text("\(store.watchedCount) of \(store.movies.count) watched")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                ForEach(filtered) { movie in
                    HStack {
                        Button {
                            store.toggleWatched(movie)
                        } label: {
                            Image(systemName: movie.watched ? "checkmark.circle.fill" : "circle")
                                .foregroundStyle(movie.watched ? .green : .secondary)
                        }
                        .buttonStyle(.plain)

                        VStack(alignment: .leading) {
                            Text(movie.title)
                                .strikethrough(movie.watched)
                            Text("\(movie.year) · \(movie.genre)")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .onDelete { store.delete(at: $0) }
            }
            .navigationTitle("Filme")
            .searchable(text: $search, prompt: "Search movies")
            .toolbar {
                Button {
                    showingAdd = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showingAdd) {
                AddMovieView { store.add($0) }
            }
        }
    }
}

#Preview {
    ContentView()
}
