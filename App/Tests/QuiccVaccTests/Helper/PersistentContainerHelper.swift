//
//  PersistentContainerHelper.swift
//  QuiccVaccTests
//
//  From Charles Augustine's Summer 2021 LumberCart application

import CoreData
import Foundation
@testable import QuiccVacc


class PersistentContainerHelper {
    func createPersistentContainer(shouldLoadStores: Bool = true) -> NSPersistentContainer {
        let storeDescription = NSPersistentStoreDescription()
        storeDescription.type = NSInMemoryStoreType
        storeDescription.shouldAddStoreAsynchronously = false

        let persistentContainer = NSPersistentContainer(name: "QuiccVacc", managedObjectModel: Injector.shared.managedObjectModel)
        persistentContainer.persistentStoreDescriptions = [storeDescription]

        if shouldLoadStores {
            persistentContainer.loadPersistentStores { _, error in
                guard error == nil else {
                    fatalError("Failed to load persistent stores for in memory persistent container: \(error!)")
                }
            }
        }

        return persistentContainer
    }

    // MARK: Properties
    static let shared = PersistentContainerHelper()
}
