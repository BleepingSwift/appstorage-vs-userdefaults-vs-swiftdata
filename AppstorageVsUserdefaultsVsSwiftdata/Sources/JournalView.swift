import SwiftUI
import SwiftData

struct JournalView: View {
    @AppStorage("showDates") private var showDates = true

    @Query(sort: \JournalEntry.date, order: .reverse) private var entries: [JournalEntry]
    @Environment(\.modelContext) private var context

    @State private var showingAddEntry = false
    @State private var newEntryText = ""
    @State private var newEntryMood = "😊"

    private let moods = ["😊", "😢", "😡", "😴", "🤔"]

    var body: some View {
        NavigationStack {
            List(entries) { entry in
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text(entry.mood)
                        Text(entry.text)
                    }
                    if showDates {
                        Text(entry.date, style: .date)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .overlay {
                if entries.isEmpty {
                    ContentUnavailableView("No Entries", systemImage: "book.closed", description: Text("Tap + to write your first journal entry."))
                }
            }
            .navigationTitle("Journal")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Toggle("Show Dates", isOn: $showDates)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddEntry = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .alert("New Entry", isPresented: $showingAddEntry) {
                TextField("What's on your mind?", text: $newEntryText)
                Button("Save") {
                    guard !newEntryText.isEmpty else { return }
                    let entry = JournalEntry(text: newEntryText, mood: newEntryMood)
                    context.insert(entry)
                    newEntryText = ""
                }
                Button("Cancel", role: .cancel) {
                    newEntryText = ""
                }
            }
        }
    }
}