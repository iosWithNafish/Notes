//
//  NotesApp.swift
//  Notes
//
//  Created by Nafish on 30/08/25.
//

import SwiftUI

@main
struct NotesApp: App {
    var body: some Scene {
        WindowGroup {
         NotesView()
        }
        .modelContainer(for: Note.self) 
    }
}
