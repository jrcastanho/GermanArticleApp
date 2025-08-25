// GameViewModel.swift

import SwiftUI

@MainActor
class GameViewModel: ObservableObject {
    private let maxSrsLevel = 6

    // MARK: - Published Properties
    @Published var levels: [Level] = []
    @Published var myWordsDeck: Deck = Deck(name: "My Words", iconName: "person.fill", words: [], isAdded: true)
    @Published var currentWord: Word? = nil
    @Published var wordsPracticedToday: Int = 0
    
    // UI State
    @Published var shouldShake = false
    @Published var showingAddWordSheet = false
    @Published var isWordVisible = true
    @Published var correctButton: String? = nil
    @Published var incorrectButton: String? = nil
    @Published var errorHapticTrigger = 0
    
    // Algorithm State
    @Published private var practicePlaylist: [Word] = []
    @Published private var troubleWords: [Word.ID] = []
    
    // File Persistence
    static let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
    static let levelsURL = documentsDirectory.appendingPathComponent("levels.json")
    static let myWordsURL = documentsDirectory.appendingPathComponent("my_words_deck.json")
    
    // MARK: - Computed Properties
    var loadedWords: [Word] {
        let cefrWords = levels.flatMap { $0.decks }.filter { $0.isAdded }.flatMap { $0.words }
        let userWords = myWordsDeck.isAdded ? myWordsDeck.words : []
        return cefrWords + userWords
    }
    
    var enabledWordsCount: Int { return loadedWords.count }
    var wordsLearned: [Word] { loadedWords.filter { $0.srsLevel >= maxSrsLevel } }
    
    // MARK: - Core Logic
    init() {
        loadData()
    }
    
    func showNextWord() {
        if practicePlaylist.isEmpty {
            generatePracticePlaylist()
        }
        
        if let lastWord = currentWord, practicePlaylist.first?.id == lastWord.id, practicePlaylist.count > 1 {
            practicePlaylist.shuffle()
        }
        
        if practicePlaylist.isEmpty {
            currentWord = nil
            return
        }
        currentWord = practicePlaylist.removeFirst()
    }
    
    func checkAnswer(tappedArticle: String) {
        guard var wordToUpdate = currentWord else { return }
        let isCorrect = tappedArticle.lowercased() == wordToUpdate.article.lowercased()
        
        if isCorrect {
            if let index = troubleWords.firstIndex(of: wordToUpdate.id) {
                troubleWords.remove(at: index)
            } else {
                wordToUpdate.srsLevel = min(wordToUpdate.srsLevel + 1, maxSrsLevel)
                wordToUpdate.nextPracticeDate = calculateNextPracticeDate(for: wordToUpdate.srsLevel)
            }
            update(word: wordToUpdate)
            self.currentWord = wordToUpdate
            updatePracticeStats(for: wordToUpdate.id)
            withAnimation(.easeInOut(duration: 0.3)) { self.isWordVisible = false }
            completion: {
                self.showNextWord()
                withAnimation(.easeInOut(duration: 0.35)) { self.isWordVisible = true }
            }
        } else {
            if !troubleWords.contains(wordToUpdate.id) {
                troubleWords.append(wordToUpdate.id)
                wordToUpdate.srsLevel = max(0, wordToUpdate.srsLevel - 1)
            }
            update(word: wordToUpdate)
            self.currentWord = wordToUpdate
            correctButton = wordToUpdate.article
            incorrectButton = tappedArticle
            errorHapticTrigger += 1
            shouldShake = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { self.shouldShake = false }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.75) {
                withAnimation(.easeInOut(duration: 0.25)) {
                    self.correctButton = nil
                    self.incorrectButton = nil
                }
            }
        }
        saveData()
    }
    
    // MARK: - "Balanced Batch" Algorithm
    
    private func generatePracticePlaylist() {
        let allWords = loadedWords
        let now = Date()
        var batch: [Word] = []
        let batchSize = 10
        
        // 1. Define Pools of available words
        var troublePool = allWords.filter { troubleWords.contains($0.id) }
        var newPool = allWords.filter { $0.srsLevel <= 1 }
        var learningPool = allWords.filter { $0.srsLevel > 1 && $0.srsLevel < maxSrsLevel }
        var masteredPool = allWords.filter { $0.srsLevel >= maxSrsLevel }

        // Helper to get prioritized words (due first, then any)
        func getPrioritizedWords(from pool: [Word], count: Int) -> [Word] {
            let due = pool.filter { $0.nextPracticeDate <= now }.shuffled()
            let notDue = pool.filter { $0.nextPracticeDate > now }.shuffled()
            return Array((due + notDue).prefix(count))
        }

        // 2. Fill slots to create a balanced batch
        
        // Slot 1: Trouble Words (high priority)
        let troubleWordsForBatch = Array(troublePool.prefix(2))
        batch.append(contentsOf: troubleWordsForBatch)
        troubleWords.removeAll()
        
        // Slot 2: Mastered Words (for long-term recall)
        let masteredWordsForBatch = getPrioritizedWords(from: masteredPool, count: 2)
        batch.append(contentsOf: masteredWordsForBatch)
        
        // Slot 3: New Words (to make progress)
        let newWordsForBatch = getPrioritizedWords(from: newPool, count: 2)
        batch.append(contentsOf: newWordsForBatch)
        
        // Slot 4: Learning Words (the main practice pool)
        let remainingSlots = batchSize - batch.count
        if remainingSlots > 0 {
            let learningWordsForBatch = getPrioritizedWords(from: learningPool, count: remainingSlots)
            batch.append(contentsOf: learningWordsForBatch)
        }
        
        // 3. De-duplicate and Finalize
        var uniqueWords: [Word] = []
        var seenIDs = Set<UUID>()
        for word in batch {
            if !seenIDs.contains(word.id) {
                uniqueWords.append(word)
                seenIDs.insert(word.id)
            }
        }
        
        // 4. Fallback if the batch is still too small or empty
        if uniqueWords.count < batchSize {
            let fallbackPool = (learningPool + newPool + masteredPool).shuffled()
            for word in fallbackPool {
                if !seenIDs.contains(word.id) {
                    uniqueWords.append(word)
                    seenIDs.insert(word.id)
                    if uniqueWords.count >= batchSize { break }
                }
            }
        }
        
        self.practicePlaylist = uniqueWords.shuffled()
    }
    
    // MARK: - Helper & Data Functions
    func update(word: Word) {
        if let indices = findIndexes(for: word.id) {
            if let levelIndex = indices.levelIndex {
                levels[levelIndex].decks[indices.deckIndex].words[indices.wordIndex] = word
            } else {
                myWordsDeck.words[indices.wordIndex] = word
            }
        }
    }
    
    func findIndexes(for wordID: UUID) -> (levelIndex: Int?, deckIndex: Int, wordIndex: Int)? {
        if let wordIndex = myWordsDeck.words.firstIndex(where: { $0.id == wordID }) { return (nil, 0, wordIndex) }
        for (levelIndex, level) in levels.enumerated() {
            for (deckIndex, deck) in level.decks.enumerated() {
                if let wordIndex = deck.words.firstIndex(where: { $0.id == wordID }) { return (levelIndex, deckIndex, wordIndex) }
            }
        }
        return nil
    }
    
    func calculateNextPracticeDate(for level: Int) -> Date {
        let now = Date()
        let seconds: TimeInterval
        switch level {
        case 1: seconds = 3600*4; case 2: seconds = 3600*8; case 3: seconds = 3600*24; case 4: seconds = 3600*24*3; case 5: seconds = 3600*24*7; case 6: seconds = 3600*24*14; default: seconds = 3600*24*60
        }
        return now.addingTimeInterval(seconds)
    }
    
    func updatePracticeStats(for wordID: UUID) {
        let defaults = UserDefaults.standard
        let calendar = Calendar.current
        let lastPracticeDate = defaults.object(forKey: "lastPracticeDate") as? Date ?? Date.distantPast
        var practicedWordIDs: [String]
        if !calendar.isDateInToday(lastPracticeDate) { practicedWordIDs = [] } else { practicedWordIDs = defaults.stringArray(forKey: "practicedWordIDs") ?? [] }
        let wordIDString = wordID.uuidString
        if !practicedWordIDs.contains(wordIDString) {
            practicedWordIDs.append(wordIDString)
            defaults.set(practicedWordIDs, forKey: "practicedWordIDs")
            defaults.set(Date(), forKey: "lastPracticeDate")
            wordsPracticedToday = practicedWordIDs.count
        }
    }
    
    func loadPracticeStats() {
        let defaults = UserDefaults.standard
        let calendar = Calendar.current
        guard let lastPracticeDate = defaults.object(forKey: "lastPracticeDate") as? Date else { return }
        if calendar.isDateInToday(lastPracticeDate) {
            let practicedWordIDs = defaults.stringArray(forKey: "practicedWordIDs") ?? []
            wordsPracticedToday = practicedWordIDs.count
        }
    }
    
    func saveData() {
        DataPersistence.save(levels, to: DataPersistence.levelsURL)
        DataPersistence.save(myWordsDeck, to: DataPersistence.myWordsURL)
    }
    
    func loadData() {
        self.levels = DataPersistence.loadLevels()
        self.myWordsDeck = DataPersistence.loadMyWordsDeck()
    }
}
