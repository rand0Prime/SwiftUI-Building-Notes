//
//  ContentView.swift
//  Animations
//
//  Created by Gunny on 12/3/26.
//

// course link: https://www.hackingwithswift.com/books/ios-swiftui/building-custom-transitions-using-viewmodifier

// custom transitions via ViewModifier

import SwiftUI

/* just like with other custom ViewModifiers, we can create custom transitions.
They start out the same by creating the template of what you would like to have happen
when the modifier is called  */
struct CornerRotateModifier: ViewModifier {
    let amount: Double
    let anchor: UnitPoint // determins where the rod will be / around which point the rotation will occur
    
    func body(content: Content) -> some View {
        content
        
        /* creates rotation animation using º and anchor point as defined in the struct above */
            .rotationEffect(.degrees(amount), anchor: anchor)
            .clipped() // creates a mask only in which the effect of rotation is visible
    }
}

extension AnyTransition { // creates extension on the transition modifier type
    static var pivot: AnyTransition {
        .modifier(
            
            // swing in counterclockwise, with rod driven through z axis in top left corner
            active: CornerRotateModifier(amount: -90, anchor: .topLeading),
            
            // starting point for swinging object
            identity: CornerRotateModifier(amount: 0, anchor: .topLeading))
    }
}



struct ContentView: View {
    
    @State private var isShowingRed = false

    
    var body: some View {
        ZStack {
            Rectangle()
                .fill(.blue)
                .frame(width: 200, height: 200)
            
            if isShowingRed { // if isShowingRed is true,
                Rectangle() // show a red rectangle and introduce it using .pivot transition
                    .fill(.red)
                    .frame(width: 200, height: 200)
                    .transition(.pivot)
            }
        }
        .onTapGesture { // makes ZStack tappable, and defines actions upon tap
            withAnimation { // animates the change of what happens upon toggle
                isShowingRed.toggle()
            }
        }
        
        
        
    }
}

#Preview {
    ContentView()
}
