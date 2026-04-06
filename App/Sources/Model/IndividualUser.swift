//
//  individualUser+CoreDataClass.swift
//
//  Created by Kale Satta-Hutton
//
//

import Foundation
import CoreData

class IndividualUser: NSManagedObject {
    convenience init(name: String, birthDate: Date, vaccineType: String, vaccineOne: Date, vaccineTwo: Date, context: NSManagedObjectContext) {
        self.init(context: context)
        
        self.name = name
        self.birthDate = birthDate
        self.vaccineType = vaccineType
        self.vaccineOne = vaccineOne
        self.vaccineTwo = vaccineTwo
    }

}
