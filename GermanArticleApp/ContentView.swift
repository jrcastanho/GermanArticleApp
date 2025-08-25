// ContentView.swift

import SwiftUI

struct ContentView: View {
    // The single source of truth for all our state and logic
    @StateObject private var viewModel = GameViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                HStack {
                    NavigationLink(destination: LevelListView(viewModel: viewModel)) {
                        Text("See Decks")
                            .font(.headline)
                    }
                    .tint(.blue)
                    
                    Spacer()
                    
                    Button("Add Word") {
                        viewModel.showingAddWordSheet = true
                    }
                    .font(.headline)
                    .tint(.blue)
                }
                .padding(.horizontal, 20)
                
                Text("Words practiced today: **\(viewModel.wordsPracticedToday)**")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .padding(.top, 1)
                
                Spacer()
                
                if let currentWord = viewModel.currentWord {
                    VStack {
                        Text("Level: \(currentWord.srsLevel)")
                            .font(.headline)
                            .foregroundColor(.blue)
                        
                        Text(currentWord.german)
                            .font(.system(size: 40, weight: .bold, design: .default))
                            .lineLimit(1)
                            .minimumScaleFactor(0.5)
                        
                        Text(currentWord.english)
                            .font(.title2)
                            .foregroundColor(.secondary)
                            .padding(.bottom, 20)
                    }
                    .opacity(viewModel.isWordVisible ? 1.0 : 0.0)
                    
                    Spacer()
                    
                    HStack(spacing: 15) {
                        ArticleButton(title: "die", correctArticle: viewModel.correctButton, incorrectArticle: viewModel.incorrectButton) { viewModel.checkAnswer(tappedArticle: "die") }
                        ArticleButton(title: "das", correctArticle: viewModel.correctButton, incorrectArticle: viewModel.incorrectButton) { viewModel.checkAnswer(tappedArticle: "das") }
                        ArticleButton(title: "der", correctArticle: viewModel.correctButton, incorrectArticle: viewModel.incorrectButton) { viewModel.checkAnswer(tappedArticle: "der") }
                    }
                    
                    NavigationLink(destination: LearnedWordsView(learnedWords: viewModel.wordsLearned)) {
                        Text("Words Learned: \(viewModel.wordsLearned.count)")
                            .font(.headline)
                            .padding(.top, 40)
                    }
                    .tint(.purple)
                    .buttonStyle(.plain)
                    
                } else {
                    Text("No active words. Please add a deck.")
                        .font(.title)
                        .foregroundColor(.secondary)
                    Spacer()
                }
            }
            .padding(40)
            .sensoryFeedback(.error, trigger: viewModel.errorHapticTrigger)
            .offset(x: viewModel.shouldShake ? -10 : 0)
            .animation(.default, value: viewModel.shouldShake)
            .onAppear {
                viewModel.loadData()
                viewModel.showNextWord()
                viewModel.loadPracticeStats()
            }
            // --- ADD THESE TWO LINES BACK ---
            .onChange(of: viewModel.levels) { viewModel.saveData() }
            .onChange(of: viewModel.myWordsDeck) { viewModel.saveData() }
            .sheet(isPresented: $viewModel.showingAddWordSheet) {
                AddWordView(myWordsDeck: $viewModel.myWordsDeck)
            }
        }
    }
}
