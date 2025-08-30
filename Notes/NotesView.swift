//
//  NotesView.swift
//  Notes
//
//  Created by Nafish on 30/08/25.
//

import SwiftUI
import SwiftData
struct NotesView: View {
    @Query(sort: \Note.date, order: .reverse) var notes: [Note]
    @Environment(\.modelContext) private var context
    @State private var showAddNote = false
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(notes) { note in
                    NavigationLink(destination: NoteDetailView(note: note)) {
                        VStack(alignment: .leading) {
                            Text(note.title)
                                .font(.headline)
                            Text(note.content)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .onDelete { indexSet in
                    for index in indexSet {
                        context.delete(notes[index])
                    }
                    try? context.save()
                }
            }
            .navigationTitle("Notes")
            .toolbar {
                Button(action: { showAddNote = true }) {
                    Label("Add", systemImage: "plus")
                }
            }
            .sheet(isPresented: $showAddNote) {
                AddNoteView()
            }
        }
    }
}

#Preview {

    let container = try! ModelContainer(for: Note.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    
    let ctx = container.mainContext
    ctx.insert(Note(title: "Sample", content: "Preview Note"))
    
    return NotesView()
        .modelContainer(container)
}






