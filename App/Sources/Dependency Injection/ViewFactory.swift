//
//  ViewFactory.swift
//
//  Created by Kale Satta-Hutton on
//

import Foundation
import SwiftUI

class ViewFactory {
    
    func rootView() -> RootView {
        RootView()
    }
    
    func consumerView() -> ConsumerView {
        ConsumerView(viewModel: ConsumerViewModel(quiccRepository: quiccRepository), viewFactory: self)
    }
    
    func businessView() -> BusinessView {
        BusinessView(viewModel: BusinessViewModel(quiccRepository: quiccRepository), viewFactory: self)
    }
    
    func generateModalQRView(generatedString: String) -> GenerateModalQRView {
        GenerateModalQRView(generatedString: generatedString)
    }
    
    func authenticateModalQRView(details: Details) -> AuthenticateModalQRView {
        AuthenticateModalQRView(details: details)
    }
    
    init(quiccRepository: QuiccRepository) {
        self.quiccRepository = quiccRepository
    }

    private let quiccRepository: QuiccRepository
}
