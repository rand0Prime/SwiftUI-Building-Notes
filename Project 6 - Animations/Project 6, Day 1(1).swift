//
//  ContentView.swift
//  Animations
//
//  Created by Gunny on 12/3/26.
//

import SwiftUI

struct ContentView: View {
    
    // defines the degree to which the scale animation will change each time it's called
    @State private var animationAmount = 1.0
    @State private var animationAmount2 = 1.0
    @State private var animationAmount3 = 1.0
    @State private var animationAmount4 = 1.0
    @State private var animationAmount5 = 1.0
    
    var body: some View {
        
        Button("Tap Me") {
            // changes amount of scaleEffect done to button
            animationAmount += 1
        }
        .padding(50)
        .background(.red)
        .foregroundStyle(.white)
        .clipShape(.circle)
        
        /* scales whatever view this method is attached to,
         defined by the state variable animationAmount. */
        .scaleEffect(animationAmount)
        
        /* applies a blur to the view, changing with animationAmount value.
         Starts at 0 (since 1 - 1 x 3 = 0) which means that the default view status is
         unblurred, and increases by 3 with the first button
         press (2 - 1) x 3 = 3, (3 - 1) x 3 = 6, etc. */
        .blur(radius: (animationAmount - 1) * 3)
        
        /* Implecit animation - whenever a change is made to the value assigned to animationAmount, this tells swiftUI to make the transition from previous
         state to next state smoother and more visually pleasing. Instead of it
         all of a sudden being larger, it shows the transition process from small to
         bigger. This applies to any/all animations attached to the view .animation
         is attached to.  */
        .animation(.default, value: animationAmount)
        
        Button("Tap Me, Too!") {
            // changes amount of scaleEffect done to button
            animationAmount2 += 1
        }
        .padding(50)
        .background(.red)
        .foregroundStyle(.white)
        .clipShape(.circle)
        .scaleEffect(animationAmount2)
        
        /* creates a springing effect at the end of the scaleEffect animation,
         causing the button to oscilate back and forth in size and settling at larger size */
        .animation((.spring(duration: 1, bounce: 0.9)), value: animationAmount2)
        
        Button("Me Three!") {
            // changes amount of scaleEffect done to button
            animationAmount3 += 1
        }
        .padding(50)
        .background(.red)
        .foregroundStyle(.white)
        .clipShape(.circle)
        .scaleEffect(animationAmount3)
        
        /* tells scaleEffect to take 2 seconds to complete its animation */
        .animation(.easeInOut(duration: 2)
            .delay(1), // tells animation to wait for 1 second before running
                   value: animationAmount3) // watches for change to animationAmount3 to trigger animation start
        
        Button("Me Four!") {
            // changes amount of scaleEffect done to button
            animationAmount4 += 1
        }
        .padding(50)
        .background(.red)
        .foregroundStyle(.white)
        .clipShape(.circle)
        .scaleEffect(animationAmount4)
        .animation( // added line break here for ease of readability
            .easeInOut(duration: 2) // this method acts on .animation itself, not .scaleEffect
            
            /* method acts on easeInOut - tells .easeInOut to loop three times,
             including reversal. In practice, the button will get larger for 2 seconds
             which counds as 1 count, then will get smaller for 2 seconds (2nd count),
             and then larger again for 2 seconds, ending as larger. If repeatCount were
             set for 2 or 4, then that would have the button back to being small, after
             which the button would snap instantly back to being larger since it needs
             to end in a way that matches the state of animationAmount4 (which is
             larger than before) */
                .repeatCount(3, autoreverses: true),
            value: animationAmount4)
        
        Button("Ugh... fine") {
            // changes amount of scaleEffect done to button
            //            animationAmount5 += 1 remove line - no longer want to manually update this
        }
        .padding(50)
        .background(.red)
        .foregroundStyle(.white)
        .clipShape(.circle)
        //        .scaleEffect(animationAmount5) remove line since we added .scaleEffect to overlay below
        
        /* Overlays create new view at same size and position on the screen as the
         view it is overlaying. This one creates a repeatedly pulsing/expanding/fading circle
         from the button outward. */
        .overlay(
            Circle() // defines the overlay as a circle matching the Button it's acting on
                .stroke(.red) // put red line around overlay circle
                .scaleEffect(animationAmount5)
                .opacity(2 - animationAmount5) // gently makes overlay more transparent over time
                .animation(
                    
                    // circle expansion starts quickly, slows down at end of animation
                    .easeOut(duration: 1)
                    
                    // repeats animation for the life of the view
                        .repeatForever(autoreverses: false),
                    value: animationAmount5)
        )
        .onAppear {
            animationAmount5 = 2
        }
        
        
        
        
    }
}

#Preview {
    ContentView()
}
