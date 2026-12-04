//
//  ContentView.swift
//  Animations
//
//  Created by Gunny on 12/3/26.
//

import SwiftUI

struct ContentView: View {
    @State private var enabled = false
    @State private var enabled2 = false
    @State private var enabled3 = false

   
    var body: some View {
        
        Button("Tap Me") {
            
            // changes enabled boolean upon button press
            enabled.toggle()
        }
        .frame(width: 200, height: 200)
        
        /* background button color is blue if enabled = true, and is red if enabled = false */
        .background(enabled ? .blue : .red)
        .foregroundStyle(.white)
        
        /* if enabled = true, set corner radius to 60; otherwise, set corner radius to 0 */
        .clipShape(.rect(cornerRadius: enabled ? 60 : 0))
        
        /* like other modifiers, order matters for .animation. Everything BEFORE the .animation
         method will be animated upon running. Anything AFTER .animation will NOT be animated and will
         change instantly with no visual transition */
        .animation(.default, value: enabled)
        
        Button("Tap Me") {
            enabled2.toggle()
        }
        .frame(width: 200, height: 200)
        .background(enabled2 ? .blue : .red)
        .foregroundStyle(.white)
        
        /* Each .animation line acts as a divider, and tells swift to animate everything ABOVE it until
         the previous .animation line, if there is one. For instance this .animation animates everything
         except for .clipShape modifier */
        .animation(.default, value: enabled2)
        .clipShape(.rect(cornerRadius: enabled2 ? 60 : 0))
        
        // ONLY animates .clipShape, since there is another .animation above animating the other modifiers
        .animation(.spring(duration: 1, bounce: 0.6), value: enabled2)
        
        Button("Tap Me") {
            enabled3.toggle()
        }
        .frame(width: 200, height: 200)
        .background(enabled3 ? .blue : .red)
        .foregroundStyle(.white)
        
        // tells swift NOT to animate everything above this .animation line
        .animation(nil, value: enabled3)
        .clipShape(.rect(cornerRadius: enabled3 ? 60 : 0))
        
        // ONLY animates .clipShape, since there is another .animation above preventing other animations
        .animation(.spring(duration: 1, bounce: 0.6), value: enabled3)
        
    }
}

#Preview {
    ContentView()
}
