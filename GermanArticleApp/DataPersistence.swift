// DataPersistence.swift

import Foundation

struct DataPersistence {
    static private let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
    static let levelsURL = documentsDirectory.appendingPathComponent("levels.json")
    static let myWordsURL = documentsDirectory.appendingPathComponent("my_words_deck.json")

    // Generic function to save any Codable object
    static func save<T: Codable>(_ data: T, to url: URL) {
        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = .prettyPrinted
            let data = try encoder.encode(data)
            try data.write(to: url, options: .atomic)
        } catch {
            print("Error saving data to \(url.lastPathComponent): \(error.localizedDescription)")
        }
    }

    // Specific function to load levels with fallback to default data
    static func loadLevels() -> [Level] {
        if let data = try? Data(contentsOf: levelsURL),
           let decodedLevels = try? JSONDecoder().decode([Level].self, from: data) {
            return decodedLevels
        }
        return CEFRData.levels // Fallback to default data
    }

    // Specific function to load the user's deck
    static func loadMyWordsDeck() -> Deck {
        if let data = try? Data(contentsOf: myWordsURL),
           let decodedDeck = try? JSONDecoder().decode(Deck.self, from: data) {
            return decodedDeck
        }
        // Fallback to a default empty deck
        return Deck(name: "My Words", iconName: "person.fill", words: [], isAdded: true)
    }
}
