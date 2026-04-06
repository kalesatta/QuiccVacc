//
//  ConsumerViewModel.swift
//
//  Created by Kale Satta-Hutton
//

import CoreData
import Foundation


class ConsumerViewModel: NSObject, ObservableObject, NSFetchedResultsControllerDelegate {
    // MARK: Action
    func saveChanges() {
        guard canSave else {
            return
        }
        canDelete = true
        formLock = true
        QRLock = false
        
        quiccRepository.add(name: name, birthDate: birthDate, vaccineType: vaccineType, vaccineOne: vaccineOne, vaccineTwo: vaccineTwo)
    }
    
    func deleteChanges () {
        guard canDelete else {
            return
        }
        if let user = individualUser {
            name = ""
            birthDate = setDate
            vaccineType = ""
            vaccineOne = setDate
            vaccineTwo = setDate
            
            canDelete = false
            formLock = false
            QRLock = true
            quiccRepository.delete(user)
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
        if resultsController != nil {
            let individualUserArray = resultsController?.fetchedObjects ?? []
            if !individualUserArray.isEmpty {
                individualUser = individualUserArray[0]
                if let user = individualUser {
                    name = user.name
                    birthDate = user.birthDate
                    vaccineType = user.vaccineType
                    vaccineOne = user.vaccineOne
                    vaccineTwo = user.vaccineTwo
                    canDelete = true
                    formLock = true
                    QRLock = false
                }
            }
        }
    }

    // MARK: Properties
    var individualUser: IndividualUser?
    @Published var canDelete = false
    @Published var formLock = false
    @Published var QRLock = true
    @Published var name = ""
    @Published var birthDate = Date()
    @Published var vaccineType = ""
    @Published var vaccineOne = Date()
    @Published var vaccineTwo = Date()
    let setDate = Date()
    let quiccRepository: QuiccRepository

    var resultsController: NSFetchedResultsController<IndividualUser>? = nil
    
    var canSave: Bool {
        !name.isEmpty && !vaccineType.isEmpty && birthDate != setDate && vaccineOne != setDate && vaccineTwo != setDate && !canDelete
    }
}
