//
//  DeckView.swift
//

import SwiftUI

// Displays card's contents for preview
struct CardView: View {
    let card: Card
    var body: some View {
        VStack(alignment: .leading) {
            Text(card.question)
                .font(.title3)
                .fontWeight(.bold)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(card.theme.background)
        .cornerRadius(10)
    }
}

struct DeckView: View {
    @Binding var deck: Deck
    @State private var showingAddCardSheet: Bool = false
    @State private var newQuestion: String = ""
    @State private var newAnswer: String = ""
    @State private var newTheme: CardTheme = .blue
    
    var body: some View {
        NavigationStack {
            VStack {
                // CODE HERE: Add button to navigate to StudyView if cards exist
                if !deck.cards.isEmpty {
                    NavigationLink(destination: StudyView(cards: deck.cards)) {
                        Text("Study Flashcards")
                            .font(.headline)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.blue.opacity(0.2))
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                }
                
                List {
                    ForEach(deck.cards.indices, id: \.self) { index in
                        CardView(card: deck.cards[index])
                    }
                    .onDelete { indexSet in
                        deck.cards.remove(atOffsets: indexSet)
                    }
                    // CODE HERE: Add delete cards functionality
                }
            }
            .navigationTitle(deck.name)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: { showingAddCardSheet = true }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .foregroundColor(.blue)
                    }
                }
            }
            .sheet(isPresented: $showingAddCardSheet) {
                NavigationStack {
                    // CODE HERE: Using forms and sections ask user for information(question and answer)
                    //            and color theme. Use picker view and for each to select the color theme
                    Form {
                        Section(header: Text("Question")) {
                            TextField("Enter question", text: $newQuestion)
                        }
                        Section(header: Text("Answer")) {
                            TextField("Enter answer",  text: $newAnswer)
                        }
                        Section(header: Text("Theme")) {
                            Picker("Theme", selection: $newTheme) {
                                ForEach(CardTheme.allCases, id: \.self) { theme in
                                    Text(theme.rawValue.capitalized)
                                }
                            }
                        }
                        
                        Button("Add Card") {
                            if !newQuestion.isEmpty && !newAnswer.isEmpty {
                                deck.cards.append(Card(question: newQuestion, answer: newAnswer, theme: newTheme))
                                newQuestion = ""
                                newAnswer = ""
                                newTheme = .blue
                                showingAddCardSheet = false
                            }
                        }
                    }
                }
            }
        }
    }
}
