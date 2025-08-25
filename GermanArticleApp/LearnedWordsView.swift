import SwiftUI

struct LearnedWordsView: View {
    let learnedWords: [Word]
    
    var body: some View {
        List {
            ForEach(learnedWords) { word in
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
        .navigationTitle("Words Learned")
    }
}
