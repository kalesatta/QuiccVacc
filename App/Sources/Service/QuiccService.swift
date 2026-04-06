//
//  QuiccService.swift
//
//  Created by Kale Satta-Hutton
//

import Combine
import CoreData
import Foundation
import OSLog

class QuiccService: QuiccRepository {
    
    
    private func saveViewContext() {
        //From Charles Augustine's Summer 2021 LumberCart application
        do {
            try persistentContainer.viewContext.save()
        }
        catch {
            Logger.shared.error("Failed to save viewContext, rolling back")
            persistentContainer.viewContext.rollback()
        }
    }
    
    private func createResultsController<T>(for delegate: NSFetchedResultsControllerDelegate, fetchRequest: NSFetchRequest<T>) -> NSFetchedResultsController<T>? where T: NSFetchRequestResult {
        //From Charles Augustine's Summer 2021 LumberCart application
        let resultsController = NSFetchedResultsController(fetchRequest: fetchRequest, managedObjectContext: persistentContainer.viewContext, sectionNameKeyPath: nil, cacheName: nil)
        resultsController.delegate = delegate

        guard let _ = try? resultsController.performFetch() else {
            return nil
        }

        return resultsController
    }
    
    func individualUserResultsController(with delegate: NSFetchedResultsControllerDelegate) -> NSFetchedResultsController<IndividualUser>? {
        let fetchRequest: NSFetchRequest<IndividualUser> = IndividualUser.fetchRequest()
        fetchRequest.sortDescriptors = [NSSortDescriptor(keyPath: \IndividualUser.name, ascending: true)]
        
        return createResultsController(for: delegate, fetchRequest: fetchRequest)
    }
    
    func delete(_ individualUser: IndividualUser) {
        persistentContainer.viewContext.delete(individualUser)

        saveViewContext()
    }
    
    func add(name: String, birthDate: Date, vaccineType: String, vaccineOne: Date, vaccineTwo: Date) {
        let _ = IndividualUser(name: name, birthDate: birthDate, vaccineType: vaccineType, vaccineOne: vaccineOne, vaccineTwo: vaccineTwo, context: persistentContainer.viewContext)

        saveViewContext()
    }
    
    func formatDateToString(date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .none
        
        return formatter.string(from: date)
    }
    
    init(persistentContainer: NSPersistentContainer){
        self.persistentContainer = persistentContainer
        
        persistentContainer.loadPersistentStores(completionHandler: { (storeDescription, error) in
            self.persistentContainer.viewContext.automaticallyMergesChangesFromParent = true
        })
    }
    
    // MARK: Properties
    private let persistentContainer: NSPersistentContainer
}
