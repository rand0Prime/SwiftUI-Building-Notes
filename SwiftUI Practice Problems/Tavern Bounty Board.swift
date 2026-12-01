//
//  ContentView.swift
//  Tavern Bounty Board
//
//  Created by Gunny on 11/30/26.
//

import SwiftUI

// new bounty template
struct Bounty {
    let target: String
    var note: String?
    let level: Int
    init(target: String, note: String?, level: Int) {
        self.target = target
        self.note = note
        self.level = level
    }
    // gives gold reward value based on recommended level
    func calculateReward() -> Int {
        return level * 50
    }
}

// existing open bounty bank
let tye = Bounty(target: "Terrible Tye", note: "far from town, high risk", level: 4)
let lisa = Bounty(target: "Lisa, the Boot", note: "martial arts master, low intel", level: 6)
let joe = Bounty(target: "Sly Joe", note: nil, level: 5)
let lennie = Bounty(target: "Wretched Lennie", note: "easy to find, few minions", level: 2)
let steve = Bounty(target: "Evil Steve", note: nil , level: 2)
let willy = Bounty(target: "Wild Willy", note: "unpredictable, questionable motives", level: 4)
let kai = Bounty(target: "Kai", note: "no solid scouting available", level: 8)
let mark = Bounty(target: "Quiet Mark", note: "no one has heard him ever speak", level: 4)

// claimed bounty background styling
struct ClaimedBountyCardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .frame(minWidth: 25, maxWidth: 100, minHeight: 150, maxHeight: 150)
            .background(.ultraThinMaterial)
            .cornerRadius(15)
            .font(.caption)
    }
}
// makes background styling an extension
extension View {
    func buttonStyle() -> some View {
        modifier(ClaimedBountyCardStyle())
    }
}

// style for turn in, abandon, claim etc.
struct styleButtonStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .buttonStyle(.borderedProminent)
    }
}
// makes button style an extension
extension View {
    func styleButton() -> some View {
        modifier(styleButtonStyle())
    }
}

struct ContentView: View {
    
    // MARK: State block
    @State private var newBounty = ""
    @State private var newBountyNote = ""
    @State private var newBountyLevel = 0
    
    @State private var maxBountyAmount = false
    @State private var goldBalance = 150
    
    @State private var openBounties = [
        tye,
        lisa,
        joe,
        lennie,
        steve,
        willy
    ]
    
    @State private var claimedBounties = [
        kai,
        mark
    ]
    
    // MARK: State func block
    
    func makeNewBounty() {
        withAnimation { // gives a little zugzh/fanciness to otherwise stale addition/removal of list items
            
            /* add a new bounty to openBounties array using Bounty struct as outside parameters,
             and it inserts the new element into the array at position 0 */
            openBounties.insert(Bounty(target: newBounty, note: newBountyNote, level: newBountyLevel), at: 0)
        }
        
        // sets newBounty infos to blank or 0
        newBounty = ""
        newBountyNote = ""
        newBountyLevel = 0
    }
    
    // take a bounty from openBounties array and adds to claimedBounties array
    func claimOpenBounty(openBounty: Bounty) {
        
        // if claimedBounties has 4 elements, an error message pops up saying you can't take more
        if claimedBounties.count > 3 {
            maxBountyAmount.toggle()
        } else { // otherwise continue with intended code
            withAnimation { // gives a nicer feel to UI experience when adding or removing items from arrays
               
                // add selected bounty to end of claimedBounties array
                claimedBounties.append(openBounty)
                
                // remove any bounty from openBounties where the target string has the same name as selected bounty
                openBounties.removeAll { $0.target.contains(openBounty.target) }
            }
        }
    }
    
    // completes bounty, adds gold to gold count and removes bounty from claimedBounties
    func turnInBounty(claimedBounty: Bounty) {
        goldBalance += claimedBounty.calculateReward()
        
        withAnimation {
            claimedBounties.removeAll { $0.target.contains(claimedBounty.target) }
        }
    }
    // abaondon bounty and returns to top of openBounties list (position 0 in array)
    func releaseClaimedBounty(claimedBounty: Bounty) {
        withAnimation {
            openBounties.insert(claimedBounty, at: 0)
            claimedBounties.removeAll { $0.target.contains(claimedBounty.target) }
        }
    }
    
    var body: some View {
        
        NavigationStack {
            
            VStack {
                HStack {
                    Text("Gold: \(goldBalance)")
                        .padding(.leading, 25)
                    Spacer()
                }
                Spacer()
                
                // MARK: claimed bounties
                Text("Claimed Bounties")
                    .font(.title)
                
                HStack {
                    // if there are any claimed bounties, list them horizontally
                    if claimedBounties.count > 0 {
                        
                        // each bounty is named its target (name) value
                        ForEach(claimedBounties, id: \.self.target) { bounty in
                            VStack {
                                Text(bounty.target)
                                Text("\(bounty.calculateReward()) Gold")
                                Button("Turn in") { // turn in bounty
                                    turnInBounty(claimedBounty: bounty)
                                }
                                .styleButton()
                                
                                Button("Abandon") { // abandon bounty
                                    releaseClaimedBounty(claimedBounty: bounty)
                                }
                                .styleButton()
                            }
                            .buttonStyle()
                        }
                    } else { // if there are no bounties claimed (claimedBounties.count = 0)
                        Text("No bounties claimed")
                            .opacity(0.50)
                    }
                }
                
                Spacer()
                
                Text("Open Bounties")
                    .font(.title)
                    .padding()
                
                // MARK: List
                List {
                    Section {
                        HStack {
                            // assigning temp values to create a new bounty
                            TextField("new bounty target", text: $newBounty)
                            TextField("Add note", text: $newBountyNote)
                            
                            // assigning level value which is used for calculating rewards
                            Picker("Rec. level", selection: $newBountyLevel) {
                                ForEach(0..<6) {
                                    Text("\($0)")
                                }
                            }
                            .pickerStyle(.navigationLink) // opens new page for level selction
                        }
                    }
                    .onSubmit { // when user hits return/enter, run makeNewBounty function
                        makeNewBounty()
                    }
                    
                    Section {
                        ForEach(openBounties, id: \.self.target) { bounty in
                            HStack {
                                Text(bounty.target)
                                    .font(.title3)
                                
                                Spacer()
                                Text("\(bounty.calculateReward()) Gold")
                                    .padding(.trailing, 20)
                                
                                Spacer()
                                Button("Claim") {
                                    claimOpenBounty(openBounty: bounty)
                                }
                                .styleButton()
                            }
                            
                            HStack {
                                Text("scouting:")
                                    .font(.caption)
                                Text(bounty.note ?? "no intel available")
                                    .font(.caption)
                            }
                        }
                    }
                } // end list
                .alert("Max bounties claimed", isPresented: $maxBountyAmount) {
                    Button("OK") { }
                } message: {
                    Text("turn in completed bounties or release incomplete bounties to claim more")
                }
                
            } // end outer V
            .padding()
            .navigationTitle("Tavern Bounty Board")
        } // end nav
    } // end body
}

#Preview {
    ContentView()
}
