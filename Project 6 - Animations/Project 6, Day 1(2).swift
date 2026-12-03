//
//  ContentView.swift
//  Animations
//
//  Created by Gunny on 12/3/26.
//

import SwiftUI

struct ContentView: View {
    

    @State private var animationAmount = 1.0
   
    
    var body: some View {
        VStack {
            
            /* increasing stepper increases animationAmount which is itself animated.
             This means that the scaleEffect in the button below will trigger
             whenever the animationAmount increases or decreases, causing the smooth
             transition from smaller to larger and vice versa, as well as the
             oscilation from large to small as it settles on final size */
            Stepper("Scale amount", value: $animationAmount.animation(
                .easeInOut(duration: 1)
                .repeatCount(3, autoreverses: true)
            ), in: 1...10)
            
            Spacer()
            
            // button size increases when tapped, but there is no animation to it
            Button ("Tap Me") {
                animationAmount += 1
            }
            .padding(40)
            .background(.red)
            .foregroundStyle(.white)
            .clipShape(.circle)
            .scaleEffect(animationAmount)
        }
    }
}

#Preview {
    ContentView()
}
