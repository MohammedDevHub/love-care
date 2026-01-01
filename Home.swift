//
//  Home.swift
//  Love&Care
//
//  Created by Ahmed Emad on 15/12/2025.
//

import SwiftUI

struct Home: View {
    //Properties
    @AppStorage("isOnboarding") var isOnboarding:Bool = false
    @State var isAnimation: Bool = false
    let Feedback = UINotificationFeedbackGenerator()
    
    
    //Body
    
    
    var body: some View {
        VStack(alignment: .center, spacing: 50.0) {
            
            ZStack {
                CircleGroupView(circleGroupColor: .gray)
                Image ("baby-boy")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, alignment: .center)
                    .offset(y: isAnimation ? 30 : -30 )
                    .animation(.easeOut(duration: 2.5).repeatForever(autoreverses: true), value: isAnimation)
            } //: ZStack
            Text("Having children just puts the whole world into perspective. Everything else just disappears")
                .padding()
                .multilineTextAlignment(.center)
                .font(.title3)
                .foregroundColor(.gray)
            
            Button {
                isOnboarding.toggle()
                playSound(soundFile: "success", soundType: "m4a")
                Feedback.notificationOccurred(.success)
            } label: {
                Image(systemName: "arrow.triangle.2.circlepath.circle.fill")
                    .imageScale(.large)
                Text("Restart")
                    .font(.system(size: 25, design: .rounded))
                    .fontWeight(.bold)
            }
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.capsule)
            
            
        } //:VStack
        .onAppear{
            DispatchQueue.main.asyncAfter(deadline: .now()+2) {
                isAnimation.toggle()
            }
        }
    }
    struct Home_Previews: PreviewProvider {
        static var previews: some View {
            Home()
        }
    }
}
