//
//  BusinessViewModelTests.swift
//  QuiccVaccTests
//
//  Created by Kale Satta-Hutton
//

import CodeScanner
import CoreData
import Foundation
import XCTest
@testable import QuiccVacc


class BusinessViewModelTests: XCTestCase {
    
    func testHandleScan() {
        // Setup
        let successResult: Result<String, CodeScannerView.ScanError> = Result.success("Kale|05/05/1997|Moderna|04/29/2021|05/20/2021")
        
        // Perform tests
        let handledScan = businessViewModel.handleScan(result: successResult)
        
        // Validate results
        XCTAssertEqual(handledScan, true, "handleScan expected a different result")
        XCTAssertEqual(businessViewModel.details?.name, "Kale", "handleScan did not populate details as expected")
        XCTAssertEqual(businessViewModel.details?.birthDate, "05/05/1997", "handleScan did not populate details as expected")
        XCTAssertEqual(businessViewModel.details?.vaccineType, "Moderna", "handleScan did not populate details as expected")
        XCTAssertEqual(businessViewModel.details?.vaccineOne, "04/29/2021", "handleScan did not populate details as expected")
        XCTAssertEqual(businessViewModel.details?.vaccineTwo, "05/20/2021", "handleScan did not populate details as expected")
    }
    
    func testHandleScanFailure() {
        // Setup
        let failureResult: Result<String, CodeScannerView.ScanError> = Result.failure(CodeScannerView.ScanError.badInput)
        // Perform tests
        let handledScan = businessViewModel.handleScan(result: failureResult)
        
        // Validate results
        XCTAssertEqual(handledScan, false, "handleScan expected a different result")
        XCTAssertEqual(businessViewModel.details?.name, nil, "handleScan did not populate details as expected")
        XCTAssertEqual(businessViewModel.details?.birthDate, nil, "handleScan did not populate details as expected")
        XCTAssertEqual(businessViewModel.details?.vaccineType, nil, "handleScan did not populate details as expected")
        XCTAssertEqual(businessViewModel.details?.vaccineOne, nil, "handleScan did not populate details as expected")
        XCTAssertEqual(businessViewModel.details?.vaccineTwo, nil, "handleScan did not populate details as expected")
    }
    
    func testHandleScanFailureSeperators() {
        // Setup
        let successResult: Result<String, CodeScannerView.ScanError> = Result.success("Kale|05/05/1997|Moderna|04/29/2021")
        
        // Perform tests
        let handledScan = businessViewModel.handleScan(result: successResult)
        
        // Validate results
        XCTAssertEqual(handledScan, false, "handleScan expected a different result")
        XCTAssertEqual(businessViewModel.details?.name, nil, "handleScan did not populate details as expected")
        XCTAssertEqual(businessViewModel.details?.birthDate, nil, "handleScan did not populate details as expected")
        XCTAssertEqual(businessViewModel.details?.vaccineType, nil, "handleScan did not populate details as expected")
        XCTAssertEqual(businessViewModel.details?.vaccineOne, nil, "handleScan did not populate details as expected")
        XCTAssertEqual(businessViewModel.details?.vaccineTwo, nil, "handleScan did not populate details as expected")
    }
    
    override func setUp() {
        mockQuiccRepository = MockQuiccRepository()
        
        businessViewModel = BusinessViewModel(quiccRepository: mockQuiccRepository)
        
        super.setUp()
    }
    
    override func tearDown() {
        businessViewModel = nil
        
        mockQuiccRepository = nil
        
        super.tearDown()
    }
    
    // MARK: Properties
    var mockQuiccRepository: MockQuiccRepository!
    var businessViewModel: BusinessViewModel!
}
