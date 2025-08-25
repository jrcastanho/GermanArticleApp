// LevelListView.swift

import SwiftUI

struct LevelListView: View {
    @ObservedObject var viewModel: GameViewModel

    var body: some View {
        ZStack {
            List {
                Section(header: Text("My Deck")) {
                    // Use the same deckRow, but now it will be toggleable
                    deckRow(for: $viewModel.myWordsDeck)
                }

                Section(header: Text("CEFR Levels")) {
                    ForEach($viewModel.levels) { $level in
                        DisclosureGroup {
                            ForEach($level.decks) { $deck in
                                deckRow(for: $deck)
                                    .padding(.leading)
                            }
                        } label: {
                            levelRow(for: $level)
                        }
                    }
                }
            }
            .navigationTitle("Decks")
        }
        .safeAreaInset(edge: .bottom) {
            wordCounterView
        }
    }
    
    // This is our new floating counter view
    private var wordCounterView: some View {
        Text("**\(viewModel.enabledWordsCount)** words for practice")
            .font(.subheadline)
            .padding()
            .background(.thinMaterial, in: Capsule())
            .padding(.bottom, 5)
    }

    // MARK: - View Builders
    
    // --- THIS FUNCTION IS NOW SIMPLIFIED ---
    /// Creates the view for a single deck row.
    @ViewBuilder
    private func deckRow(for deck: Binding<Deck>) -> some View {
        HStack {
            NavigationLink(destination: DeckDetailView(deck: deck)) {
                Image(systemName: deck.wrappedValue.iconName)
                    .font(.title3)
                    .foregroundColor(.accentColor)
                    .frame(width: 35)
                
                Text(deck.wrappedValue.name)
            }
            
            Spacer()
            
            // This button now works for ALL decks, including "My Words"
            Button(action: {
                deck.wrappedValue.isAdded.toggle()
            }) {
                Image(systemName: deck.wrappedValue.isAdded ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundColor(deck.wrappedValue.isAdded ? .green : .gray)
            }
            .buttonStyle(.plain)
        }
    }
    
    // No changes needed for the functions below
    @ViewBuilder
    private func levelRow(for level: Binding<Level>) -> some View {
        HStack {
            levelSelectionButton(for: level)
            Text(level.wrappedValue.name)
                .font(.title2)
                .fontWeight(.bold)
            Spacer()
        }
        .contentShape(Rectangle())
    }
    
    @ViewBuilder
    private func levelSelectionButton(for level: Binding<Level>) -> some View {
        let state = level.wrappedValue.selectionState
        Button(action: {
            let selectAll = state != .all
            for i in level.wrappedValue.decks.indices {
                level.wrappedValue.decks[i].isAdded = selectAll
            }
        }) {
            Image(systemName: selectionIcon(for: state))
                .font(.title2)
                .foregroundColor(state == .none ? .gray : .accentColor)
        }
        .buttonStyle(.plain)
    }
    
    private func selectionIcon(for state: SelectionState) -> String {
        switch state {
        case .none: return "circle"
        case .partial: return "minus.circle.fill"
        case .all: return "checkmark.circle.fill"
        }
    }
}
