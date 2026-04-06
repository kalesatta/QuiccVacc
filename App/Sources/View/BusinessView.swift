//
//  BusinessView.swift
//
//  Created by Kale Satta-Hutton
//

import CodeScanner //from https://www.hackingwithswift.com/books/ios-swiftui/scanning-qr-codes-with-swiftui
import SwiftUI

struct BusinessView: View {
    
    var body: some View {
        NavigationView {
            VStack {
                Image(systemName: "qrcode")
                    .foregroundColor(.green)
                    .font(.system(size:150))
                    .padding(.all, 50)
                Button(action: {
                        codeScannerModalView = true
                    }, label: {
                        Label("Authenticate QRCode", systemImage: "camera.fill")
                    })
                    .padding(.bottom, 200.0)
                    .font(.title)
                    .accessibilityElement()
                    .accessibilityIdentifier("Authenticate QRCode Button")
                    .accessibilityLabel("Authenticate QRCode")
                    .accessibility(addTraits: .isButton)
                
            }.sheet(isPresented: $codeScannerModalView) {
                CodeScannerView(codeTypes: [.qr], simulatedData: "Kale|05/05/1997|Moderna|04/29/2021|05/20/2021", completion: {result in
                    if(viewModel.handleScan(result: result)) {
                        authenticateModalQRView = true
                    }
                    codeScannerModalView = false
                })
            }
            .sheet(isPresented: $authenticateModalQRView) {
                viewFactory.authenticateModalQRView(details: viewModel.details!)
            }
        }.navigationTitle("Business")
        .navigationBarTitleDisplayMode(.inline)
        
    }
    
    init(viewModel: BusinessViewModel, viewFactory: ViewFactory) {
        self.viewModel = viewModel
        self.viewFactory = viewFactory
    }
    
    
    @ObservedObject var viewModel: BusinessViewModel
    @State var codeScannerModalView = false
    @State var authenticateModalQRView = false
    let viewFactory: ViewFactory
    
}

struct BusinessView_Previews: PreviewProvider {
    static var previews: some View {
        Injector.shared.viewFactory.businessView()
    }
}
