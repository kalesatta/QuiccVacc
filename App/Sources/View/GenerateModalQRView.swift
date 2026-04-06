//
//  GenerateQRView.swift
//
//  Created by Kale Satta-Hutton
//


import SwiftUI
import CoreImage.CIFilterBuiltins

struct QrCodeImage {
    //From https://swdevnotes.com/swift/2021/create-qr-code-swiftui/
    let context = CIContext()

    func generateQRCode(from text: String) -> UIImage {

        var qrImage = UIImage(systemName: "xmark.circle") ?? UIImage()
        let data = Data(text.utf8)
        let filter = CIFilter.qrCodeGenerator()
        filter.setValue(data, forKey: "inputMessage")

        let transform = CGAffineTransform(scaleX: 20, y: 20)
        if let outputImage = filter.outputImage?.transformed(by: transform) {
            if let image = context.createCGImage(
                outputImage,
                from: outputImage.extent) {
                qrImage = UIImage(cgImage: image)
            }
        }
        return qrImage
    }

}


struct GenerateModalQRView: View {
    var body: some View {
        Image(uiImage: qrCodeImage.generateQRCode(from: generatedString))
            .resizable()
            .scaledToFit()
            .frame(width: 200, height: 200)
            .accessibilityIdentifier("QRCode")
        
    }
    
    
    init(generatedString: String){
        self.generatedString = generatedString
    }
    
    var generatedString: String
    var qrCodeImage = QrCodeImage()
}

struct GenerateModalQRView_Previews: PreviewProvider {
    static var previews: some View {
        Injector.shared.viewFactory.generateModalQRView(generatedString: "Kale|05/05/1997|Moderna|04/29/2021|05/20/2021")
    }
}
