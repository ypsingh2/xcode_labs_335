//
//  StudyView.swift

import SwiftUI

struct StudyView: View {
    let cards: [Card]
    @State private var currentIndex: Int = 0
    @State private var isFlipped: Bool = false
    @State private var isRandom: Bool = false
    @State private var shuffledCards: [Card] = []
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                // CODE HERE: Display current card’s question or answer, tappable to flip (ZStack, Text, tap gesture)
                ZStack {
                    RoundedRectangle(cornerRadius: 15)
                        .fill((isRandom ? shuffledCards[currentIndex].theme.background : cards[currentIndex].theme.background))
                        .frame(height: 200)
                        .shadow(radius: 5)
                    
                    Text(isFlipped ?
                         (isRandom ? shuffledCards[currentIndex].answer : cards[currentIndex].answer) :
                            (isRandom ? shuffledCards[currentIndex].question : cards[currentIndex].question))
                    .font(.title2)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .padding()
                }
                .onTapGesture {
                    isFlipped.toggle()
                }
                                
                // CODE HERE: Add buttons for previous and next cards (HStack, Button, disable)
                HStack {
                    Button("Previous") {
                        if currentIndex > 0 {
                            currentIndex -= 1
                            isFlipped = false
                        }
                    }
                    .disabled(currentIndex == 0)
                    
                    Spacer()
                    
                    Button("Next") {
                        if currentIndex < (isRandom ? shuffledCards.count - 1 : cards.count - 1) {
                            currentIndex  += 1
                            isFlipped = false
                        }
                    }
                    .disabled(currentIndex == (isRandom ? shuffledCards.count - 1 : cards.count - 1))
                }
                .padding(.horizontal)
                                
                // CODE HERE: Add toggle button for random/sequential order
                Toggle(isOn: $isRandom) {
                    Text("Random Order")
                }
                .padding()
                .onChange(of: isRandom) {
                    if isRandom {
                        shuffledCards.shuffle()
                        currentIndex = 0
                    }
                    else {
                        currentIndex = 0
                    }
                    isFlipped = false
                }
            }
            .navigationTitle("Study Flashcards")
            .onAppear {
                shuffledCards = cards
            }
        }
    }
}
