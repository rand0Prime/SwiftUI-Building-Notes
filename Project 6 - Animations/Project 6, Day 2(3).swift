//
//  ContentView.swift
//  Animations
//
//  Created by Gunny on 12/3/26.
//

// course link: https://www.hackingwithswift.com/books/ios-swiftui/showing-and-hiding-views-with-transitions

// transitions

import SwiftUI

struct ContentView: View {
    
    @State private var isShowingRed = false

    
    var body: some View {
        VStack {
            Button("Tap Me") {
                withAnimation {
                    isShowingRed.toggle() // toggle boolean on button tap
                }
            }
        }
        
        if isShowingRed { // if isShowingRed = true
            
            // show a red rectangle with modifiers
            Rectangle()
                .fill(.red)
                .frame(width: 200, height: 200)
            
            /* .asymetric transition allows for different animations to occur
             on appearance vs disappearance of a view. In this case, when the view
             appears it scales up to full size, and when it goes away it fades away */
                .transition(.asymmetric(insertion: .scale, removal: .opacity))
        }
        
    }
}

#Preview {
    ContentView()
}
