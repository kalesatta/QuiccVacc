//
//  Injector.swift
//
//  Created by Kale Satta-Hutton
//

import CoreData
import Foundation

class Injector {
    private init () {
        //From Charles Augustine's Summer 2021 LumberCart application
        let bundle = Bundle(for: IndividualUser.self)
        let modelURL = bundle.url(forResource: "QuiccVacc", withExtension: "momd")!
        managedObjectModel = NSManagedObjectModel(contentsOf: modelURL)!
        
        persistentContainer = NSPersistentContainer(name: "Model", managedObjectModel: managedObjectModel)
        quiccRepository = QuiccService(persistentContainer: persistentContainer)
        viewFactory = ViewFactory(quiccRepository: quiccRepository)
    }
    
    let persistentContainer: NSPersistentContainer
    let quiccRepository: QuiccRepository
    let managedObjectModel: NSManagedObjectModel
    let viewFactory: ViewFactory
    static let shared = Injector()
}
