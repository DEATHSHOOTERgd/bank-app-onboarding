//
//  LoginView.swift
//  bank-app-onboarding
//
//  Created by Giampaolo Delgado Olea on 12/4/26.
//

import SwiftUI

struct LoginView: View {
    @State private var name: String = "Giampaolo"
    
    var body: some View{
        VStack{
            Text("Hola, \(name)")
                .font(.largeTitle)
                .foregroundStyle(.white)
            TextField("Username", text: $name)
                .padding(16)
                .foregroundStyle(Color.white)
                .background(Color.clear)
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .strokeBorder(Color.white, lineWidth: 2)
                )
            
            SecureField("Password", text: $name)
                .padding(16)
                .foregroundStyle(Color.white)
                .background(Color.clear)
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .strokeBorder(Color.white, lineWidth: 2)
                )
            
            Button(action:{}){
                Text("Login")
                    .frame(maxWidth: .infinity)
                    .padding(20)
                    .background(Color(red:210/255,green:0,blue:110/255))
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            Divider()
                .frame(height: 2)
                .background(.white)
                .padding(.bottom, 20)
            Button(action:{}){
                Image("fingerprint")
                    .resizable()
                    .renderingMode(.template)
                    .foregroundStyle(.white)
                    .frame(width: 50, height: 50)
                    .frame(maxWidth: .infinity)
                    .padding(10)
            }.background(Color.clear)
                .foregroundColor(.white)
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .strokeBorder(Color.white, lineWidth: 2)
                )
        }.padding(.horizontal)
    }
}
