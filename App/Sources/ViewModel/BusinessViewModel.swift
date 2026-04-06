//
//  BusinessViewModel.swift
//
//  Created by Kale Satta-Hutton
//

import CoreData
import CodeScanner
import Foundation

class BusinessViewModel: NSObject, ObservableObject, NSFetchedResultsControllerDelegate {
    // MARK: Action
    func handleScan(result: Result<String, CodeScannerView.ScanError>) -> Bool {
        //from https://www.hackingwithswift.com/books/ios-swiftui/scanning-qr-codes-with-swiftui
        
        switch result {
        case .success(let code):
            let tempDetails = code.components(separatedBy: "|")
            guard tempDetails.count == 5 else { return false }
            details = Details(name: tempDetails[0], birthDate: tempDetails[1], vaccineType: tempDetails[2], vaccineOne: tempDetails[3], vaccineTwo: tempDetails[4])
            
            return true
        
        case .failure:
            print("Scanning failed")
            
            return false
        }
    }

    // MARK: NSFetchedResultsController
    func controllerWillChangeContent(_ controller: NSFetchedResultsController<NSFetchRequestResult>) {
        objectWillChange.send()
    }

    // MARK: Initialization
    init(quiccRepository: QuiccRepository) {
        self.quiccRepository = quiccRepository
        
        super.init()

        resultsController = quiccRepository.individualUserResultsController(with: self)
    }

    // MARK: Properties
    var details: Details?
    
    let quiccRepository: QuiccRepository

    var resultsController: NSFetchedResultsController<IndividualUser>? = nil

}

