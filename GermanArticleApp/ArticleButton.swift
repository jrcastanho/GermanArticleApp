// ArticleButton.swift

import SwiftUI

struct ArticleButton: View {
    let title: String
    let correctArticle: String?
    let incorrectArticle: String?
    let action: () -> Void
    
    var body: some View {
        Button(title, action: action)
            .font(.title2).fontWeight(.semibold)
            .frame(maxWidth: .infinity, minHeight: 60)
            .background(backgroundColor)
            .foregroundColor(foregroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .disabled(correctArticle != nil)
    }
    
    private var backgroundColor: Color {
        if title == correctArticle { return .feedbackCorrect }
        else if title == incorrectArticle { return .feedbackIncorrect }
        else { return .blue }
    }
    
    private var foregroundColor: Color {
        if title == correctArticle || title == incorrectArticle { return .black }
        else { return .white }
    }
}
