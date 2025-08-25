import SwiftUI

struct DeckDetailView: View {
    @Binding var deck: Deck
    
    var body: some View {
        List {
            ForEach($deck.words) { $word in
                HStack {
                    Text("\(word.article) \(word.german)")
                        .font(.headline)
                    
                    Text(word.english)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    Text("Level: \(word.srsLevel)")
                        .foregroundColor(.blue)
                }
            }
        }
        .navigationTitle(deck.name)
    }
}
