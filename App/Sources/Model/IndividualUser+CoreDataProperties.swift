//
//  individualUser+CoreDataProperties.swift
//
//  Created by Kale Satta-Hutton
//
//

import Foundation
import CoreData


extension IndividualUser {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<IndividualUser> {
        return NSFetchRequest<IndividualUser>(entityName: "IndividualUser")
    }

    @NSManaged public var name: String
    @NSManaged public var birthDate: Date
    @NSManaged public var vaccineType: String
    @NSManaged public var vaccineOne: Date
    @NSManaged public var vaccineTwo: Date

}

extension IndividualUser : Identifiable {

}
