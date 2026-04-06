//
//  QuiccVaccUITests.swift
//  QuiccVaccUITests
//
//  Created by Kale Satta-Hutton on 8/15/21.
//

import XCTest

class QuiccVaccUITests: XCTestCase {
    override func setUp() {
        super.setUp()

        continueAfterFailure = false
        let app = XCUIApplication()
        app.launch()

        //XCTAssertTrue(app.wait(for: .runningForeground, timeout: 1), "The application did not reach the runningForeground state")
    }
    
    func testConsumerViewAndGenerateModalQRView() {
        let app = XCUIApplication()
        
        let tables = app.tables
        
        let deleteButton = app.buttons["Delete Button"]
        XCTAssertTrue(deleteButton.exists, "Could not find delete button")
        deleteButton.tap()
        
        let name = tables.textFields["name"]
        XCTAssertTrue(name.exists, "Could not find name textField")
        
        let userName = UUID().uuidString
        name.tap()
        name.typeText(userName)
        if app.buttons["Return"].exists {
            app.buttons["Return"].tap()
        }
        XCTAssertEqual(userName, name.value as? String, "Generated string is not expected name")
        
        let vaccineType = tables.textFields["vaccineType"]
        XCTAssertTrue(vaccineType.exists, "Could not find vaccineType textField")
        let vaccineName = UUID().uuidString
        vaccineType.tap()
        vaccineType.typeText(vaccineName)
        if app.buttons["Return"].exists {
            app.buttons["Return"].tap()
        }
        XCTAssertEqual(vaccineName, vaccineType.value as? String, "Generated string is not expected name")
        
        let birthDatePicker = tables.datePickers["birthDate"]
        let birthDateMonthPickerWheel = birthDatePicker.pickerWheels.element(boundBy: 0)
        let birthDateDayPickerWheel = birthDatePicker.pickerWheels.element(boundBy: 1)
        let birthDateYearPickerWheel = birthDatePicker.pickerWheels.element(boundBy: 2)
        XCTAssertTrue(birthDatePicker.exists, "Could not find birthDate datePicker")
        XCTAssertTrue(birthDateMonthPickerWheel.exists, "Could not find birthDate month pickerWheel")
        XCTAssertTrue(birthDateDayPickerWheel.exists, "Could not find birthDate day pickerWheel")
        XCTAssertTrue(birthDateYearPickerWheel.exists, "Could not find birthDate year pickerWheel")
        
        birthDateMonthPickerWheel.adjust(toPickerWheelValue: "May")
        birthDateDayPickerWheel.adjust(toPickerWheelValue: "5")
        birthDateYearPickerWheel.adjust(toPickerWheelValue: "1997")
        XCTAssertEqual(birthDateMonthPickerWheel.value as? String, "May")
        XCTAssertEqual(birthDateDayPickerWheel.value as? String, "5")
        XCTAssertEqual(birthDateYearPickerWheel.value as? String, "1997")
        
        
        let vaccineOnePicker = tables.datePickers["vaccineOne"]
        let vaccineOneMonthPickerWheel = vaccineOnePicker.pickerWheels.element(boundBy: 0)
        let vaccineOneDayPickerWheel = vaccineOnePicker.pickerWheels.element(boundBy: 1)
        let vaccineOneYearPickerWheel = vaccineOnePicker.pickerWheels.element(boundBy: 2)
        XCTAssertTrue(vaccineOnePicker.exists, "Could not find vaccineOne datePicker")
        XCTAssertTrue(vaccineOneMonthPickerWheel.exists, "Could not find vaccineOne month pickerWheel")
        XCTAssertTrue(vaccineOneDayPickerWheel.exists, "Could not find vaccineOne day pickerWheel")
        XCTAssertTrue(vaccineOneYearPickerWheel.exists, "Could not find vaccineOne year pickerWheel")
        
        vaccineOneMonthPickerWheel.adjust(toPickerWheelValue: "April")
        vaccineOneDayPickerWheel.adjust(toPickerWheelValue: "21")
        vaccineOneYearPickerWheel.adjust(toPickerWheelValue: "2021")
        XCTAssertEqual(vaccineOneMonthPickerWheel.value as? String, "April")
        XCTAssertEqual(vaccineOneDayPickerWheel.value as? String, "21")
        XCTAssertEqual(vaccineOneYearPickerWheel.value as? String, "2021")
        
        let form = tables["User Form"]
        XCTAssertTrue(form.exists, "Could not find user form")
        form.swipeUp()
        
        let vaccineTwoPicker = tables.datePickers["vaccineTwo"]
        let vaccineTwoMonthPickerWheel = vaccineTwoPicker.pickerWheels.element(boundBy: 0)
        let vaccineTwoDayPickerWheel = vaccineTwoPicker.pickerWheels.element(boundBy: 1)
        let vaccineTwoYearPickerWheel = vaccineTwoPicker.pickerWheels.element(boundBy: 2)
        XCTAssertTrue(vaccineTwoPicker.exists, "Could not find vaccineTwo datePicker")
        XCTAssertTrue(vaccineTwoMonthPickerWheel.exists, "Could not find vaccineTwo month pickerWheel")
        XCTAssertTrue(vaccineTwoDayPickerWheel.exists, "Could not find vaccineTwo day pickerWheel")
        XCTAssertTrue(vaccineTwoYearPickerWheel.exists, "Could not find vaccineTwo year pickerWheel")
        
        vaccineTwoMonthPickerWheel.adjust(toPickerWheelValue: "May")
        vaccineTwoDayPickerWheel.adjust(toPickerWheelValue: "20")
        vaccineTwoYearPickerWheel.adjust(toPickerWheelValue: "2021")
        XCTAssertEqual(vaccineTwoMonthPickerWheel.value as? String, "May")
        XCTAssertEqual(vaccineTwoDayPickerWheel.value as? String, "20")
        XCTAssertEqual(vaccineTwoYearPickerWheel.value as? String, "2021")
        
        
        let saveButton = app.buttons["Save Button"]
        XCTAssertTrue(saveButton.exists, "Could not find save button")
        XCTAssertTrue(saveButton.isEnabled, "Save button is not enabled")
        saveButton.tap()
        
        let generateQRButton = app.buttons["Generate QRCode Button"]
        XCTAssertTrue(generateQRButton.exists, "Could not find generate QRCode Button")
        XCTAssertTrue(generateQRButton.isEnabled, "Generate QRCode button is not enabled")
        generateQRButton.tap()
        
        let QRImage = app.images["QRCode"]
        XCTAssertTrue(QRImage.exists, "Could not find QRImage")
        QRImage.swipeDown(velocity: .fast)
    
        XCTAssertTrue(deleteButton.exists, "Could not find delete button")
        XCTAssertTrue(deleteButton.isEnabled, "Delete button is not enabled")
        deleteButton.tap()
    }
    
    func testRootViewBusinessViewAndAuthenticateQRView() {
        let app = XCUIApplication()
        
        let tabBar = app.tabBars["Tab Bar"]
        XCTAssertTrue(tabBar.exists, "Could not find tabBar")
        
        let consumerButton = tabBar.buttons["Consumer"]
        XCTAssertTrue(consumerButton.exists, "Could not find consumer tab bar button")
        
        let businessButton = tabBar.buttons["Business"]
        XCTAssertTrue(businessButton.exists, "Could not find business tab bar button")
        
        businessButton.tap()
        
        let authenticateQRButton = app.buttons["Authenticate QRCode Button"]
        XCTAssertTrue(authenticateQRButton.exists, "Could not find authenticateQRButton")
        authenticateQRButton.tap()
        app.staticTexts["You're running in the simulator, which means the camera isn't available. Tap anywhere to send back some simulated data."].tap()
        
        let name = app.staticTexts["name"]
        XCTAssert(name.exists, "Could not find name static text")
        
        let birthDate = app.staticTexts["birthDate"]
        XCTAssert(birthDate.exists, "Could not find birthDate static text")
        
        let vaccineType = app.staticTexts["vaccineType"]
        XCTAssert(vaccineType.exists, "Could not find vaccineType static text")
        
        let vaccineOne = app.staticTexts["vaccineOne"]
        XCTAssert(vaccineOne.exists, "Could not find vaccineOne static text")
        
        let vaccineTwo = app.staticTexts["vaccineTwo"]
        XCTAssert(vaccineTwo.exists, "Could not find vaccineTwo static text")
        
        XCTAssertEqual(name.label, "Kale", "name is not expected value")
        XCTAssertEqual(birthDate.label, "05/05/1997", "name is not expected value")
        XCTAssertEqual(vaccineType.label, "Moderna", "name is not expected value")
        XCTAssertEqual(vaccineOne.label, "04/29/2021", "name is not expected value")
        XCTAssertEqual(vaccineTwo.label, "05/20/2021", "name is not expected value")
        app.children(matching: .window).element(boundBy: 0).children(matching: .other).element.children(matching: .other).element(boundBy: 0).swipeDown()
    }
}
