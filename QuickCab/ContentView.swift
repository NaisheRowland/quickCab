//
//  ContentView.swift
//  QuickCab
//
//  Created by Naishe Rowland  on 10/15/25.
//

import SwiftUI

struct WelcomePage: View {
    @State private var animate = false
    var body: some View {
        
            NavigationStack {
                ZStack {
                    Color.gray.opacity(0.3)
                        .ignoresSafeArea()
                    VStack {
                        Image("logo1")
                            .resizable()
                            .scaledToFit()
                            .scaleEffect(animate ? 1 : 0.8)
                            .opacity(animate ? 1 : 0)
                            .animation(.easeOut(duration: 1.5), value: animate)

                        Text("Your Ride, Your Price, Your Way")
                            .italic()
                                .font(.headline)
                                .multilineTextAlignment(.center)
                                .padding()
                                .opacity(animate ? 1 : 0)
                                .offset(y: animate ? 0 : 20)   // slide up effect
                                .animation(.easeOut(duration: 1.5).delay(0.5), value: animate)
                        
                        
                    }
                
                    
             
                            NavigationLink(destination: SignUpPage()) {
                                
                                
                                
                                VStack{
                                    Spacer()
                                    Text("Get Started")
                                        .padding()
                                        .background(Color.yellow)
                                        .foregroundColor(.white)
                                        .cornerRadius(10)
                                        .font(.headline)
                                }

                            }
                    
                            .onAppear {
                                animate = true
                            }
            }
                
    }
        }
       
        }
       
    


#Preview {
   
        WelcomePage()
    

}
