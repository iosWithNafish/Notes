//
//  NoteDetailView.swift
//  Notes
//
//  Created by Nafish on 30/08/25.
//

import SwiftUI

struct NoteDetailView: View {
    @Bindable var note: Note
    
    var body: some View {
        Form{
            TextField("Title", text: $note.title)
            TextField("Content", text: $note.content)
            DatePicker("Date", selection: $note.date,displayedComponents: .date)
        }
        .navigationTitle("Edit Note")
    }
}

#Preview {
    NoteDetailView(note: (Note(title: "Sample Note", content: "This .....")))
}
