//
//  AddNoteView.swift
//  Notes
//
//  Created by Nafish on 30/08/25.
//

import SwiftUI

struct AddNoteView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) private var context
    @State private var title = ""
    @State private var content = ""
    var body: some View {
        NavigationStack {
            Form{
                TextField("Title", text: $title)
                TextField("Content", text: $content, axis: .vertical)
            }
            .navigationTitle("New Note")
            .toolbar{
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let note = Note(title: title, content: content)
                        context.insert(note)
                        do {
                            try context.save()   // force save
                            dismiss()
                        } catch {
                            print("Save error:", error.localizedDescription)
                        }
                    }

                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel"){dismiss()}
                }
            }
        }
    }
}

#Preview {
    AddNoteView()
}
