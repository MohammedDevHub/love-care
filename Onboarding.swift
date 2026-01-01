//
//  Onboarding.swift
//  Love&Care
//
//  Created by Ahmed Emad on 15/12/2025.
//

import SwiftUI

struct Onboarding: View {
    //Properties
    @AppStorage("isOnboarding") var isOnboarding:Bool = true
    @State var isAnimating: Bool = false
    @State var imageOffset : CGSize = CGSize(width: 0.0, height: 0.0)
    @State var buttonOffset : CGFloat = 0.0
    @State var buttonWidth : Double = UIScreen.main.bounds.width - 80
    let Feedback = UINotificationFeedbackGenerator()
    
    //Body
    var body: some View {
        ZStack {
            Color("ColorBlue")
                .ignoresSafeArea(.all)
            
            VStack{
                //:Header
                VStack{
                    Text(abs(imageOffset.width) > 0 ?"Care" : "Love") 
                        .font(.system(size: 60))
                        .fontWeight(.heavy)
                        .foregroundColor(.white)
                    
                    Text("Life doesn't come with a manua, it comes with a mother")
                        .font(.title3)
                        .fontWeight(.light)
                        .foregroundColor(.white)
                        .padding(.horizontal,10)
                        .multilineTextAlignment(.center)
                }//:VStack
                .offset(y: isAnimating ? 0 : -40)
                .animation(.easeOut(duration: 1), value: isAnimating)

                Spacer()
                ZStack {
                    CircleGroupView(circleGroupColor: .white)
                        .offset(x: imageOffset.width * -1)
                        .blur(radius: abs(imageOffset.width)/5, opaque: false)
                    Image("happy-pregnant")
                        .resizable()
                        .scaledToFit()
                        .offset(x: imageOffset.width, y: 0)
                        .rotationEffect(.degrees(imageOffset.width/15))
                        .scaleEffect(isAnimating ? 1: 0.8)
                        .animation(.easeOut(duration: 0.5), value: isAnimating)
                        .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.5), radius: 8, x: 3, y: 30)
                        .overlay(
                            Image(systemName: "arrow.left.and.right.circle")
                                .font(.system(size: 40, weight: .ultraLight, design: .rounded))
                                .foregroundColor(.white)
                                .opacity(abs(imageOffset.width) > 0 ? 0 : 1)
                            ,alignment: .bottom
                        )
                        .frame(width: 300, alignment: .center)
                        .gesture(DragGesture()
                            .onChanged({ gesture in
                                if abs (gesture.translation.width) <= 150 {
                                    imageOffset = gesture.translation
                                }
                            })
                                .onEnded({ _ in
                                    withAnimation (.easeOut(duration: 0.5)){
                                        imageOffset = .zero
                                    }
                                })
                        )
                }//:ZStack
                Spacer()
                ZStack {
                    Capsule()
                        .fill(.white.opacity(0.2))
                    Capsule()
                        .fill(.white.opacity(0.2))
                        .padding(8)
                    Text("Start")
                        .font(.system(size: 30, design: .rounded))
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    HStack {
                        Capsule()
                            .fill(Color("ColorRed"))
                            .frame(width: 80 + buttonOffset)
                        Spacer()
                    }
                    HStack {
                        ZStack {
                            Circle()
                                .fill(Color("ColorRed"))
                            Circle()
                                .fill(.black.opacity(0.2))
                                .padding(8)
                            Image(systemName: "chevron.right.2")
                                .font(.system(size: 24, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                        }
                        .frame(width: 80, alignment: .center)
                        .offset(x: buttonOffset)
                        .gesture(DragGesture()
                            .onChanged({ gesture in
                                if gesture.translation.width > 0.0 && buttonOffset <= buttonWidth - 80 {
                                    buttonOffset = gesture.translation.width
                                }
                            })
                                .onEnded ({ _ in
                                    
                                    withAnimation(.easeOut(duration: 0.5)) {
                                    if buttonOffset >= buttonWidth / 2 {
                                        isOnboarding  = false
                                        playSound(soundFile: "chimeup", soundType: "mp3")
                                        Feedback.notificationOccurred(.success)
                                    } else {
                                        buttonOffset = 0
                                        Feedback.notificationOccurred(.error)
                                    }
                                    }
                                })
                        )
                       
                        Spacer()
                    }
                    }
                    .frame(height: 80, alignment: .center)
                    .padding(.horizontal,40)
                    .offset(y: isAnimating ? 0 : 40)
                    .animation(.easeOut(duration: 1), value: isAnimating)
                
                }
            }
        .onAppear() {
            isAnimating.toggle()
        }
        }
    }
    
    struct Onboarding_Previews: PreviewProvider {
        
        static var previews: some View {
            Onboarding()
        }
    }
    
    

