//
//  BGQRCodeView.swift
//  bank-app-onboarding
//
//  Created by Giampaolo Delgado Olea on 12/4/26.
//

import CoreFoundation
import CoreImage.CIFilterBuiltins
import SwiftUI

struct BGQRCodeView: View {
    let content: String
    var size: CGFloat = 200
    var foreground: UIColor = UIColor(red:22/255,green:15/255,blue:65/255, alpha:1)
    var background: Color = .white
    var logo: String = "bglogo"
    
    var body: some View {
        ZStack {
            if let image = makeQR() {
                Image(uiImage: image)
                    .interpolation(.none)
                    .resizable()
                    .scaledToFit()
                    .frame(width: size, height: size)
                    .cornerRadius(10)
            }
            Image(logo)
                .resizable()
                .scaledToFit()
                .frame(width: size * 0.2, height: size * 0.2)
                .padding(8)
                .background(Color.white)  // white padding so QR modules don't bleed into logo
                .cornerRadius(8)
        }
    }
    
    private func makeQR() -> UIImage? {
        let context = CIContext()
        let filter = CIFilter.qrCodeGenerator()
        filter.message = Data(content.utf8)
        filter.correctionLevel = "H"
        
        guard let ciImage = filter.outputImage else { return nil }
        
        let colorFilter = CIFilter.falseColor()
        colorFilter.inputImage = ciImage
        colorFilter.color0 = CIColor(color: foreground)
        colorFilter.color1 = CIColor(color: .white)
        
        guard let colored = colorFilter.outputImage else { return nil }
        let scaled = colored.transformed(by: CGAffineTransform(scaleX: 12, y: 12))
        guard let cgImage = context.createCGImage(scaled, from: scaled.extent) else { return nil }
        return UIImage(cgImage: cgImage)
    }
}
