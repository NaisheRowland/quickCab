//
//  SignUpPage.swift
//  QuickCab
//
//  Created by Naishe Rowland  on 10/15/25.
//

import SwiftUI

struct SignUpPage: View {
    
    @State private var email:String = ""
    @State private var password:String = ""
    private var line: some View {
        VStack{
            Divider()
                .frame(height : 1)
        }
    }
    
    
    var body: some View {
        NavigationView{
            ZStack{
                Color.gray.opacity(0.3)
                    .ignoresSafeArea()
                ScrollView{
                    VStack(alignment:.center, spacing: 16 ){
                        //logo
                        Image("logo1")
                            .resizable()
                            .frame(width: 350, height: 200)
                            .padding()
                        
                        //title
                        Text("Your Ride, Your Price, Your Way")
                            .font(.title2)
                            .fontWeight(.semibold)
                        Spacer().frame(height: 12)
                        
                        
                        //textfields
                        TextField("Email or phone number", text: $email)
                            .textFieldStyle(.roundedBorder)
                            .padding(.leading)
                            .padding(.trailing)
                        SecureField("password", text: $password)
                            .textFieldStyle(.roundedBorder)
                            .padding(.leading)
                            .padding(.trailing)
                        // forgot password
                        
                        NavigationLink(destination: forgotPassword()) {
//                        HStack {
//                            Spacer()
//                            Button{
//                                
//                            }label: {
//                                Text("Forgot password")
//                                    .font(.subheadline)
//                            }
                            HStack{
                                Spacer()
                                Text("forgot Password")
                                    .padding()
                                   
                                    .foregroundColor(.white)
                                    .cornerRadius(10)
                                    .font(.subheadline)
                                    .bold()
                            }
                        }
                                    
                        
                     
                        
                        // sign up
                        Button{
                            
                        }label: {
                            Text("Sign Up")
                                .foregroundStyle(.white)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Capsule().fill())
                            
                        }
                        // the long line thing for or
                        HStack(spacing: 16){
                            line
                            Text("or")
                                .fontWeight(.semibold)
                            line
                        }
                        .foregroundStyle(.gray)
                    }
                    .padding()
                }
            }
        }
    }
}
#Preview {
    SignUpPage()
}
