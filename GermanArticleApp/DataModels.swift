// In DataModels.swift

import Foundation

// MARK: - Data Models

enum SelectionState {
    case none, partial, all
}

struct Level: Identifiable, Codable, Equatable {
    var id = UUID()
    let name: String // e.g., "A1", "A2"
    var decks: [Deck]
    
    // This new computed property checks the state of the decks inside
    var selectionState: SelectionState {
        let selectedDecks = decks.filter { $0.isAdded }.count
        
        if selectedDecks == 0 {
            return .none
        } else if selectedDecks == decks.count {
            return .all
        } else {
            return .partial
        }
    }
}

struct Deck: Identifiable, Codable, Equatable {
    var id = UUID()
    let name: String
    let iconName: String
    var words: [Word]
    var isAdded: Bool = false
}

struct Word: Identifiable, Codable, Equatable {
    var id = UUID()
    let german: String
    let english: String
    let article: String
    
    var srsLevel: Int = 0
    var nextPracticeDate: Date = Date()
}
