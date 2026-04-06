//
//  QuiccRepository.swift
//
//  Created by Kale Satta-Hutton
//

import Combine
import CoreData
import Foundation

protocol QuiccRepository {
    func add(name: String, birthDate: Date, vaccineType: String, vaccineOne: Date, vaccineTwo: Date)
    func delete(_ individualUser: IndividualUser)
    func formatDateToString(date: Date) -> String
    
    func individualUserResultsController(with delegate: NSFetchedResultsControllerDelegate) -> NSFetchedResultsController<IndividualUser>?
}
