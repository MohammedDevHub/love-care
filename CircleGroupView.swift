//
//  CircleGroupView.swift
//  Love&Care
//
//  Created by Ahmed Emad on 18/12/2025.
//

import SwiftUI

struct CircleGroupView: View {
    var circleGroupColor : Color = .red
    @State var isAnimation: Bool = false
    var body: some View {
        
        ZStack {
            Circle()
                .stroke(circleGroupColor.opacity(0.2), lineWidth: 40)
                .frame(width: 260, height: 260, alignment: .center)
            Circle()
                .stroke(circleGroupColor.opacity(0.2), lineWidth: 80)
                .frame(width: 260, height: 260, alignment: .center)
            
        }//:ZStack
        .scaleEffect(isAnimation ? 1: 0.5)
        .animation(.easeOut(duration: 1), value: isAnimation)
        .onAppear() {
            isAnimation.toggle()
        }
        
    }
}

#Preview {
    CircleGroupView()
}
