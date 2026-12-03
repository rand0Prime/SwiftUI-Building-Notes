//
//  ContentView.swift
//  Animations
//
//  Created by Gunny on 12/3/26.
//

import SwiftUI

struct ContentView: View {
    
    // set value for spinº to happen on button press
    @State private var animationAmount = 0.0
   
    var body: some View {
        
        Button("Tap Me") {
            
            /* tells animationAmount to update with visual changes as defined
             within callsite, in this case it will spring for a second, overshoot
             a bit and then bounce back to its final position */
            withAnimation(.spring(duration: 3, bounce: 0.5)) {
                animationAmount += 1440 // add 4 full 360º rotations
            }
        }
               .padding(50)
               .background(.red)
               .foregroundStyle(.white)
               .clipShape(.circle)
        
                /* rotates view a number of degrees as defined at callsite,
                 in this case it references animationAmount. for Axis values,
                 this determines in which direction and orientation the button
                 will spin. In this case, the button will spin on the x-axis and
                 z-axis, meaning the button will spin towards/away from the user (x)
                 and clockwise/counterclockwise (z-axis). imaging a metal rod driven
                 through each axis value, and the button spinning around that axis. */
               .rotation3DEffect(.degrees(animationAmount), axis: (x: 1, y: 0, z: 1))
    }
}

#Preview {
    ContentView()
}
