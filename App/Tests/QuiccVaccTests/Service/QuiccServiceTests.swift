//
//  QuiccServiceTests.swift
//  QuiccVaccTests
//
//  Created by Kale Satta-Hutton on 8/15/21.
//

import CoreData
import Foundation
import XCTest
@testable import QuiccVacc


class QuiccServiceTests: XCTestCase {
    // MARK: Tests
    func testAdd() throws {
        // Setup data
        let date = Date()
        
        // Perform test
        quiccService.add(name: "Test Name", birthDate: date, vaccineType: "Test Vaccine", vaccineOne: date+86400, vaccineTwo: date+172800)
        
        // Validate results
        let fetchRequest: NSFetchRequest<IndividualUser> = IndividualUser.fetchRequest()
        let context = persistentContainer.newBackgroundContext()
        context.performAndWait {
            guard let allIndividualUser = try? context.fetch(fetchRequest) else {
                XCTFail("Failed to fetch IndividualUser after adding a IndividualUser object")
                return
            }

            XCTAssertEqual(allIndividualUser.count, 1, "IndividualUser count was not 1 after adding a IndividualUser object")

            let fetchedIndividualUser = allIndividualUser[0]
            XCTAssertEqual(fetchedIndividualUser.name, "Test Name", "The fetched IndividualUser did not have the correct name")
            XCTAssertEqual(fetchedIndividualUser.birthDate, date, "The fetched IndividualUser did not have the correct birthdate")
            XCTAssertEqual(fetchedIndividualUser.vaccineType, "Test Vaccine", "The fetched IndividualUser did not have the correct vaccine type")
            XCTAssertEqual(fetchedIndividualUser.vaccineOne, date+86400, "The fetched IndividualUser did not have the correct vaccine one date")
            XCTAssertEqual(fetchedIndividualUser.vaccineTwo, date+172800, "The fetched IndividualUser did not have the correct vaccine two date")
        }
    }
    
    func testDelete() throws {
        // Setup data
        let date = Date()
        let individualUser = IndividualUser(name: "Test Name", birthDate: date, vaccineType: "Test Vaccine", vaccineOne: date+86400, vaccineTwo: date+172800, context: persistentContainer.viewContext)
        try? persistentContainer.viewContext.save()
        
        // Perform test
        quiccService.delete(individualUser)
        
        // Validate results
        let fetchRequest: NSFetchRequest<IndividualUser> = IndividualUser.fetchRequest()
        let context = persistentContainer.newBackgroundContext()
        context.performAndWait {
            guard let allIndividualUser = try? context.fetch(fetchRequest) else {
                XCTFail("Failed to fetch IndividualUser after adding a IndividualUser object")
                return
            }

            XCTAssertEqual(allIndividualUser.count, 0, "IndividualUser count was not 0 after adding a IndividualUser object")
        }
    }
    
    func testFormatDateToString() throws {
        // Setup data
        let date = Date()
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .none
        
        // Perform test
        let newDate = quiccService.formatDateToString(date: date)
        
        // Validate results
        XCTAssertEqual(newDate, formatter.string(from: date), "Date was not formatted to string properly")
    }
    
    func testIndividualUserResultsController() {
        // Setup data
        let date = Date()
        let _ = IndividualUser(name: "Test Name", birthDate: date, vaccineType: "Test Vaccine", vaccineOne: date+86400, vaccineTwo: date+172800, context: persistentContainer.viewContext)
        let delegate = MockNSFetchedResultsControllerDelegate()
        
        // Perform test
        let resultsController = quiccService.individualUserResultsController(with: delegate)
        
        XCTAssertTrue(resultsController?.delegate === delegate, "Results controller delegate was unexpected instance")
       
        // Validate results
        guard let resultsControllerIndividualUser = resultsController?.fetchedObjects else {
            XCTFail("Results controller IndividualUser were nil")
            return
        }

        let fetchRequest: NSFetchRequest<IndividualUser> = IndividualUser.fetchRequest()
        fetchRequest.sortDescriptors = [NSSortDescriptor(keyPath: \IndividualUser.name, ascending: true)]
        let fetchedResults = try! persistentContainer.viewContext.fetch(fetchRequest)

        XCTAssertEqual(resultsControllerIndividualUser.count, fetchedResults.count, "Indiviudal User results controller count did not match fetched results count")
        
    }
    
    override func setUp()  {
        persistentContainer = PersistentContainerHelper.shared.createPersistentContainer(shouldLoadStores: false)
        quiccService = QuiccService(persistentContainer: persistentContainer)

//        let _ = expectation(forNotification: .quiccRepositoryInitializationFinished, object: quiccService)
//        waitForExpectations(timeout: 1)
    }

    override func tearDown() {
        quiccService = nil
        persistentContainer = nil
    }

    // MARK: Properties
    var persistentContainer: NSPersistentContainer!
    var quiccService: QuiccService!
}
