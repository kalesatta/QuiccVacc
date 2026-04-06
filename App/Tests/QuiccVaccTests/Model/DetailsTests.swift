//
//  DetailsTests.swift
//  QuiccVaccTests
//
//  Created by Kale Satta-Hutton on 8/15/21.
//

import Foundation
import XCTest
@testable import QuiccVacc

class DetailsTest: XCTestCase {
    func testDetails() throws {
        let details = Details(name: "Test Name", birthDate: "12/34/5678", vaccineType: "Test Vaccine", vaccineOne: "87/65/4321", vaccineTwo: "01/23/4567")
        
        XCTAssertEqual(details.name, "Test Name", "Details property was unexpected")
        XCTAssertEqual(details.birthDate, "12/34/5678", "Details property was unexpected")
        XCTAssertEqual(details.vaccineType, "Test Vaccine", "Details property was unexpected")
        XCTAssertEqual(details.vaccineOne, "87/65/4321", "Details property was unexpected")
        XCTAssertEqual(details.vaccineTwo, "01/23/4567", "Details property was unexpected")
    }
}
