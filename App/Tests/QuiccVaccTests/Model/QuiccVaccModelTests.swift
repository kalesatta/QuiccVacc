//
//  QuiccVaccTests.swift
//  QuiccVaccTests
//
//  Created by Kale Satta-Hutton
//

import Foundation
import XCTest
@testable import QuiccVacc

class QuiccVaccModelTests: XCTestCase {
    func testConvenienceInitializer() throws {
        // Setup data
        let date = Date()
        let persistentContainer = PersistentContainerHelper.shared.createPersistentContainer()
        let individualUser = IndividualUser(name: "Test Name", birthDate: date, vaccineType: "Test Vaccine", vaccineOne: date+86400, vaccineTwo: date+172800, context: persistentContainer.viewContext)
        try! persistentContainer.viewContext.save()
        
        XCTAssertEqual(individualUser.name, "Test Name", "IndividualUser property was unexpected")
        XCTAssertEqual(individualUser.birthDate, date, "IndividualUser property was unexpected")
        XCTAssertEqual(individualUser.name, "Test Name", "IndividualUser property was unexpected")
        XCTAssertEqual(individualUser.vaccineOne, date+86400, "IndividualUser property was unexpected")
        XCTAssertEqual(individualUser.vaccineTwo, date+172800, "IndividualUser property was unexpected")
        XCTAssert(individualUser.managedObjectContext == persistentContainer.viewContext, "IndividualUser property was unexpected")
    }
}
