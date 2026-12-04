//
//  ContentView.swift
//  Animations
//
//  Created by Gunny on 12/3/26.
//

// course link: https://www.hackingwithswift.com/books/ios-swiftui/animating-gestures

// gestures

import SwiftUI

struct ContentView: View {
    
    // set default size of user drag to be 0 by default; there is no movement while it is not being touched
    @State private var dragAmount = CGSize.zero
    @State private var dragAmount2 = CGSize.zero
    
    let letters = Array("Hello World")
    @State private var enabled = false
    @State private var dragAmount3 = CGSize.zero
    
    var body: some View {
        
        LinearGradient(colors: [.yellow, .red], startPoint: .topLeading, endPoint: .bottomTrailing)
        
        // confines linear gradient to a 300x200 rectangle
            .frame(width: 300, height: 200)
            .clipShape(.rect(cornerRadius: 20))
        
        /* allows for view to have its position manipulated by changing the x and y coordinates,
         facilitated by the dragAmount state variable in this case. Can also have discrete x and y
         values if wanted */
            .offset(dragAmount)
        
        /* calls for DragGesture to be attached to view, enabling it to be manipulated by touch */
            .gesture(
                DragGesture()
                    .onChanged { dragAmount = $0.translation } // move view equal to difference in x/y coordinates as dragAmount changes
                    .onEnded {_ in dragAmount = .zero } // snaps view back to starting point as user releases view
            )
        // applies animation to entire view
            .animation(.bouncy, value: dragAmount)
        
        LinearGradient(colors: [.yellow, .red], startPoint: .topLeading, endPoint: .bottomTrailing)
            .frame(width: 300, height: 200)
            .clipShape(.rect(cornerRadius: 20))
            .offset(dragAmount2)
            .gesture(
                DragGesture()
                    .onChanged { dragAmount2 = $0.translation }
                    .onEnded { _ in
                        
                        // applies animation to only the onEnded method, since withAnimation is contained with { }
                        withAnimation(.bouncy) {
                            dragAmount2 = .zero }
                    }
            )
        
        // creates a trailing snake animation which snaps back to center and changes view color on release
        HStack(spacing: 0) {
            
            /* creates a loop for each letter in array 'letters' where:  */
            ForEach(0..<letters.count, id: \.self) { num in // placeholder temp variable 'num' subs in each letter from array
                Text(String(letters[num])) // gives each letter in the array the following modifiers
                    .padding(5)
                    .font(.title)
                    .background(enabled ? .blue : .red) // change background color from blue to red as dragAmount is toggled
                    .offset(dragAmount3) // allows for letter's position to be modified by dragAmount3 value
                    
                /* animates entire letter block with a brief delay which gets longer for each letter, which is
                 what gives the delayed snake effect when dragging the letters around on screen. */
                    .animation(.linear.delay(Double(num) / 20), value: dragAmount3)
                
            }
            .gesture(
                DragGesture()
                    .onChanged { dragAmount3 = $0.translation }
                    .onEnded { _ in
                        dragAmount3 = .zero
                        enabled.toggle()
                    }
            )
        }
        
    }
}

#Preview {
    ContentView()
}
