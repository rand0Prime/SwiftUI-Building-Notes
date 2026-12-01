//
//  ContentView.swift
//  Word Scramble
//
//  Created by Gunny on 11/23/26.
//

// tutorial course link: https://www.hackingwithswift.com/100/swiftui/30
// https://www.hackingwithswift.com/books/ios-swiftui/word-scramble-wrap-up

import SwiftUI

struct ContentView: View {
    
    // MARK: state bank
    @State private var usedWords = [String]()
    @State private var rootWord = ""
    @State private var newWord = ""
    
    @State private var errorTitle = ""
    @State private var errorMessage = ""
    @State private var showingError = false
    @State private var currentWordScore = 0
    @State private var letterCount = 0
    @State private var longestWord = ""
    
    var body: some View {
        NavigationStack {
            // new list with user input field at the top
            
            HStack {
                Text("Score: \(currentWordScore)  |")
                Text("Total letters used: \(letterCount)")
            }
            Text("Longest word: \(longestWord)")
            List {
                Section {
                    TextField("Enter your new word", text: $newWord)
                        // keeps words from auto-capitalizing upon entry
                        .textInputAutocapitalization(.never)
                }
                Section {
                    /* takes array of used words and lists them with a
                     circled number of how many letters are in each word */
                    ForEach(usedWords, id: \.self) { word in
                        HStack {
                            Image(systemName: "\(word.count).circle")
                            Text(word)
                        }
                    }
                }
            }
            .navigationTitle(rootWord) // change title to new word when changed
            .onSubmit(addNewWord) // runs guard checks from function when entering usedWord to array
            .onAppear(perform: startGame) // when app loads, runs startGame function
            
            // alert body code
            .alert(errorTitle, isPresented: $showingError) {
                Button("OK") { }
            } message: {
                Text(errorMessage)
            }
            .toolbar {
                Button("New word", action: startGame)
            }
        }
    }
    
    func addNewWord() {
        /* temp constant to manipulate within the function without messing up @state variable.
        makes lowercase, removes spaces and new lines */
        let answer = newWord.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        
        // ensure word is at least one letter long
        guard answer.count > 2 else {
            wordError(title: "Word too short", message: "I know you know bigger words than that!")
            return
        }
        
        guard answer != rootWord else {
            wordError(title: "Word is root word", message: "That is cheating! Pick a new word.")
            return
        }
        
        /* run isOriginal function, ensures word has not been used already.
         If word has been used already, display wordError error message */
        guard isOriginal(word: answer) else {
            wordError(title: "Word used already", message: "Be more original")
            return
        }

       /* run isPossible function, ensures word can be made from rootWord letters.
         If word cannot be made, display wordError error message */
        guard isPossible(word: answer) else {
            wordError(title: "Word not possible", message: "You can't spell that word from '\(rootWord)'!")
            return
        }

        /* run isReal function, ensure word exists and is not a misspelling.
         If word is not real, display wordError error message */
        guard isReal(word: answer) else {
            wordError(title: "Word not recognized", message: "You can't just make them up, you know!")
            return
        }
        
        /* gives slight fade-in to first item in list and then each new word pushes
         previous words down. Adds each new word to top of list (at array elelemt position 0) */
        withAnimation {
            usedWords.insert(answer, at: 0)
        }
        newWord = "" // clear textField
        currentWordScore += 1 // update word score
        letterCount += answer.count // undate letter count
        if answer.count > longestWord.count { // updates longest word if answer is longer than current record
            longestWord = answer
        }
    }
    
    // run bundle checks to ensure app has what it needs in order to run correctly
    func startGame() {
        currentWordScore = 0
        letterCount = 0
        longestWord = ""
        usedWords.removeAll()
        if let startWordsURL = Bundle.main.url(forResource: "start", withExtension: "txt") {
            if let startWords = try? String(contentsOf: startWordsURL, encoding: .ascii) {
                let allWords = startWords.components(separatedBy: "\n")
                rootWord = allWords.randomElement() ?? "silkworm"
            return
            }
        }
    // print message if func startGame cannot complete
    fatalError("Could not load start.txt from bundle")
    
    }
    
    /* returns 'true' if array usedWords does not contain user input word*/
    func isOriginal(word: String) -> Bool {
        !usedWords.contains(word)
    }

    /* systematically check each letter of user word and confirm it exists in the rootWord also */
    func isPossible(word: String) -> Bool {
        var tempWord = rootWord // make temporary variable copy of rootWord for use in this function
    
        for letter in word { // for each letter in user-provided word
            if let pos = tempWord.firstIndex(of: letter) { // find first instance of that letter within rootWord
                tempWord.remove(at: pos) // and remove that letter from rootWord
            } else {
                return false
            }
        }
        return true
    }
    
    /* make spellchecker, the hard way, since swift doesn't make it easy... */
    func isReal(word: String) -> Bool {
        let checker = UITextChecker()
        let range = NSRange(location: 0, length: word.utf16.count)
        let misspelledRange = checker.rangeOfMisspelledWord(in: word, range: range, startingAt: 0, wrap: false, language: "en")
        return misspelledRange.location == NSNotFound
        
    }
 
    /* fill error message with @State error message variables */
    func wordError(title: String, message: String) {
        errorTitle = title
        errorMessage = message
        showingError = true
    }
}

#Preview {
    ContentView()
}
