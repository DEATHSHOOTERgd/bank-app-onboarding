//
//  PaymentView.swift
//  bank-app-onboarding
//
//  Created by Giampaolo Delgado Olea on 12/4/26.
//

import SwiftUI

struct PaymentView: View {
    
    var body: some View{
        VStack{
            Text("Scan the QR code to continue:")
                .font(.largeTitle)
                .foregroundStyle(.white)
                .multilineTextAlignment(.center)
            BGQRCodeView(content: "https://youtu.be/WiMusFiNFek?si=OJHOAmeJVzD7O5Nb")
        }.padding(.horizontal)
    }
}
