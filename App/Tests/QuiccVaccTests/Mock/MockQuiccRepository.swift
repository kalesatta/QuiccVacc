//
//  MockQuiccRepository.swift
//  QuiccVaccTests
//
//  Created by Kale Satta-Hutton
//


import Combine
import CoreData
import Foundation
@testable import QuiccVacc

class MockQuiccRepository: QuiccRepository {
    // MARK: QuiccRepository
    func add(name: String, birthDate: Date, vaccineType: String, vaccineOne: Date, vaccineTwo: Date) {
        addHandler?(name, birthDate, vaccineType, vaccineOne, vaccineTwo)
    }
    
    func delete(_ individualUser: IndividualUser) {
        deleteHandler?(individualUser)
    }
    
    func formatDateToString(date: Date) -> String {
        formatDateToStringHandler!(date)
    }
    
    func individualUserResultsController(with delegate: NSFetchedResultsControllerDelegate) -> NSFetchedResultsController<IndividualUser>? {
        individualUserResultsControllerHandler?(delegate)
    }
    
    // MARK: Properties
    var addHandler: ((String, Date, String, Date, Date) -> Void)?
    var deleteHandler: ((IndividualUser) -> Void)?
    var formatDateToStringHandler: ((Date) -> String)?
    var individualUserResultsControllerHandler: ((NSFetchedResultsControllerDelegate) -> NSFetchedResultsController<IndividualUser>?)?
}
