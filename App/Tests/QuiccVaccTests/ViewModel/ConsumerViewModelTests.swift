//
//  ConsumerViewModelTests.swift
//  QuiccVaccTests
//
//  Created by Kale Satta-Hutton
//

import CoreData
import Foundation
import XCTest
@testable import QuiccVacc


class ConsumerViewModelTests: XCTestCase {
    
    func testSaveChanges() {
        // Setup data
        let date = Date()
        let expectedName = "Test Name"
        let expectedVaccine = "Test Vaccine"
        

        // Setup mock
        var invocationCount = 0
        mockQuiccRepository.addHandler = { name, birthDate, vaccineType, vaccineOne, vaccineTwo in
            invocationCount += 1
            
            XCTAssertEqual(name, expectedName, "The addHandler parameter value was unexpected")
            XCTAssertEqual(birthDate, date, "The addHandler parameter value was unexpected")
            XCTAssertEqual(vaccineType, expectedVaccine, "The addHandler parameter value was unexpected")
            XCTAssertEqual(vaccineOne, date+86400, "The addHandler parameter value was unexpected")
            XCTAssertEqual(vaccineTwo, date+172800, "The addHandler parameter value was unexpected")
        }

        // Perform test
        consumerViewModel.name = expectedName
        consumerViewModel.birthDate = date
        consumerViewModel.vaccineType = expectedVaccine
        consumerViewModel.vaccineOne = date+86400
        consumerViewModel.vaccineTwo = date+172800
        consumerViewModel.saveChanges()

        // Validate results
        XCTAssertEqual(consumerViewModel.formLock, true, "formLock value was not reassigned")
        XCTAssertEqual(consumerViewModel.canDelete, true, "canDelete value was not reassigned")
        XCTAssertEqual(consumerViewModel.QRLock, false, "QRLock value was not reassigned")
        XCTAssertEqual(invocationCount, 1, "The addHandler was not invoked one time")
    }
    
    func testSaveChangesInvalidValues() {
        // Setup mock
        var invocationCount = 0
        mockQuiccRepository.addHandler = { name, birthDate, vaccineType, vaccineOne, vaccineTwo in
            invocationCount += 1
            XCTFail("Unexpected call to addHandler")
        }
        
        // Perform test
        consumerViewModel.name = ""
        consumerViewModel.birthDate = consumerViewModel.setDate
        consumerViewModel.vaccineType = ""
        consumerViewModel.vaccineOne = consumerViewModel.setDate
        consumerViewModel.vaccineTwo = consumerViewModel.setDate
        consumerViewModel.saveChanges()
        
        // Validate results
        XCTAssertEqual(invocationCount, 0, "The addHandler was invoked unexpectedly")
    }
    
    func testDeleteChanges() {
        // Setup data
        let date = Date()
        let expectedName = "Test Name"
        let expectedVaccine = "Test Vaccine"
        //let individualUser = IndividualUser(name: expectedName, birthDate: date, vaccineType: expectedVaccine, vaccineOne: date+86400, vaccineTwo: date+172800, context:)

        // Setup mock
        var invocationCount = 0
        mockQuiccRepository.deleteHandler = { [self] individualUser in
            invocationCount += 1
            
            XCTAssertEqual(consumerViewModel.name, "", "The deleteHandler parameter value was unexpected")
            XCTAssertEqual(consumerViewModel.birthDate, consumerViewModel.setDate, "The deleteHandler parameter value was unexpected")
            XCTAssertEqual(consumerViewModel.vaccineType, "", "The deleteHandler parameter value was unexpected")
            XCTAssertEqual(consumerViewModel.vaccineOne, consumerViewModel.setDate, "The deleteHandler parameter value was unexpected")
            XCTAssertEqual(consumerViewModel.vaccineTwo, consumerViewModel.setDate, "The deleteHandler parameter value was unexpected")
        }

        // Perform test
        consumerViewModel.canDelete = true
        consumerViewModel.name = expectedName
        consumerViewModel.birthDate = date
        consumerViewModel.vaccineType = expectedVaccine
        consumerViewModel.vaccineOne = date+86400
        consumerViewModel.vaccineTwo = date+172800
        consumerViewModel.deleteChanges()

        // Validate results
        XCTAssertEqual(consumerViewModel.formLock, false, "formLock value was not reassigned")
        XCTAssertEqual(consumerViewModel.canDelete, true, "canDelete value was not reassigned")
        XCTAssertEqual(consumerViewModel.QRLock, true, "QRLock value was not reassigned")
        XCTAssertEqual(invocationCount, 0, "The deleteHandler was invoked unexpectedly")
    }
    
    func testDeleteChangesInvalidValues() {
        // Setup mock
        var invocationCount = 0
        mockQuiccRepository.deleteHandler = { individualUser in
            invocationCount += 1
            XCTFail("Unexpected call to deleteHandler")
        }

        // Perform test
        consumerViewModel.canDelete = false
        consumerViewModel.deleteChanges()

        // Validate results
        XCTAssertEqual(consumerViewModel.formLock, false, "formLock value was not reassigned")
        XCTAssertEqual(consumerViewModel.canDelete, false, "canDelete value was not reassigned")
        XCTAssertEqual(consumerViewModel.QRLock, true, "QRLock value was not reassigned")
        XCTAssertEqual(invocationCount, 0, "The deleteHandler was not invoked one time")
    }
    
    func testCanSave() {
        // Setup data
        let date = Date()
        let expectedName = "Test Name"
        let expectedVaccine = "Test Vaccine"
        consumerViewModel.name = expectedName
        consumerViewModel.birthDate = date
        consumerViewModel.vaccineType = expectedVaccine
        consumerViewModel.vaccineOne = date+86400
        consumerViewModel.vaccineTwo = date+172800
        
        // Perform test
        let result = consumerViewModel.canSave
        
        // Validate results
        XCTAssertEqual(result, true, "The canSave property had an unexpected value")
    }
    
    func testCanSaveInvalidValues() {
        // Setup data
        consumerViewModel.name = ""
        consumerViewModel.birthDate = consumerViewModel.setDate
        consumerViewModel.vaccineType = ""
        consumerViewModel.vaccineOne = consumerViewModel.setDate
        consumerViewModel.vaccineTwo = consumerViewModel.setDate
        
        // Perform test
        let result = consumerViewModel.canSave
        
        // Validate results
        XCTAssertEqual(result, false, "The canSave property had an unexpected value")
    }
    
    // MARK: Test Life Cycle
    override func setUp() {
        mockQuiccRepository = MockQuiccRepository()

        consumerViewModel = ConsumerViewModel(quiccRepository: mockQuiccRepository)

        super.setUp()
    }

    override func tearDown() {
        consumerViewModel = nil

        mockQuiccRepository = nil

        super.tearDown()
    }

    // MARK: Properties
    var mockQuiccRepository: MockQuiccRepository!
    var consumerViewModel: ConsumerViewModel!
}
