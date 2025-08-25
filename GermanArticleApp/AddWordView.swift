// AddWordView.swift

import SwiftUI

struct AddWordView: View {
    @Environment(\.dismiss) var dismiss
    
    @Binding var myWordsDeck: Deck // Binds directly to the one deck
    
    @State private var germanWord = ""
    @State private var englishTranslation = ""
    @State private var selectedArticle = "der"
    @State private var showingDuplicateWarning = false
    
    let articles = ["der", "die", "das"]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Form {
                    Section(header: Text("New Word")) {
                        TextField("German Word", text: $germanWord)
                            .autocorrectionDisabled()
                        TextField("English Translation", text: $englishTranslation)
                        Picker("Article", selection: $selectedArticle) {
                            ForEach(articles, id: \.self) { article in
                                Text(article)
                            }
                        }
                    }
                    
                    Button("Add Word") {
                        addWord()
                    }
                }
                .navigationTitle("Add a New Word")
                
                if showingDuplicateWarning {
                    Text("Word already exists!")
                        .foregroundColor(Color.red)
                        .font(.subheadline)
                        .transition(.opacity)
                        .onAppear {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                showingDuplicateWarning = false
                            }
                        }
                }
            }
        }
    }
    
    func addWord() {
        // Logic is now much simpler
        if myWordsDeck.words.contains(where: { $0.german.lowercased() == germanWord.lowercased() }) {
            showingDuplicateWarning = true
        } else {
            let newWord = Word(german: germanWord, english: englishTranslation, article: selectedArticle)
            myWordsDeck.words.append(newWord)
            dismiss()
        }
    }
}
