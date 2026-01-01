//
//  ContentView.swift
//  Love&Care
//
//  Created by Ahmed Emad on 15/12/2025.
//

import SwiftUI


struct ContentView: View {
    //Properties
    @AppStorage("isOnboarding") var isOnboarding: Bool = true
    
    
    //Body
    
    var body: some View {
        
        if isOnboarding {
            Onboarding()
            
        } else {
            Home()
            
        }
    }
    
}


//Preview
struct ContentView_Previews: PreviewProvider {
    
    static var previews: some View {
        ContentView()
        
        
    }
    
    
}


