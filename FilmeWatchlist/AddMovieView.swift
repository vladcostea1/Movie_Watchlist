import SwiftUI

struct AddMovieView: View {
    @Environment(\.dismiss) private var dismiss
    var onSave: (Movie) -> Void

    @State private var title = ""
    @State private var year = Calendar.current.component(.year, from: .now)
    @State private var genre = "Drama"

    private let genres = ["Action", "Comedy", "Crime", "Drama", "Horror", "Sci-Fi", "Thriller"]

    var body: some View {
        NavigationStack {
            Form {
                TextField("Title", text: $title)
                Stepper("Year: \(year)", value: $year, in: 1900...2100)
                Picker("Genre", selection: $genre) {
                    ForEach(genres, id: \.self) { Text($0) }
                }
            }
            .navigationTitle("Add movie")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        onSave(Movie(title: title, year: year, genre: genre))
                        dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
}
