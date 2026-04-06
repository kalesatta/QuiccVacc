//
//  AuthenticateQRView.swift
//
//  Created by Kale Satta-Hutton
//

import SwiftUI

struct AuthenticateModalQRView: View {
    var body: some View {
        Form {
            Section(header: Text("Name")) {
                HStack {
                    Image(systemName: "person.circle.fill").imageScale(.large)
                        .foregroundColor(.accentColor)
                    Text(name)
                        .font(.title)
                        .accessibilityIdentifier("name")
                }
            }
            Section(header: Text("Date of birth")) {
                HStack {
                    Image(systemName: "calendar.circle.fill").imageScale(.large)
                        .foregroundColor(.accentColor)
                    Text(birthDate)
                        .font(.title)
                        .accessibilityIdentifier("birthDate")
                }
            }
            Section(header: Text("Vaccine type:")) {
                HStack {
                    Image(systemName: "cross.case.fill").imageScale(.large)
                        .foregroundColor(.accentColor)
                    Text(vaccineType)
                    .font(.title)
                    .accessibilityIdentifier("vaccineType")
                }
            }
            Section(header: Text("Date of first vaccine")) {
                HStack {
                    Image(systemName: "calendar.circle.fill").imageScale(.large)
                        .foregroundColor(.accentColor)
                    Text(vaccineOne)
                        .font(.title)
                        .accessibilityIdentifier("vaccineOne")
                }
            }
            Section(header: Text("Date of second vaccine")) {
                HStack {
                    Image(systemName: "calendar.circle.fill").imageScale(.large)
                        .foregroundColor(.accentColor)
                    Text(vaccineTwo)
                        .font(.title)
                        .accessibilityIdentifier("vaccineTwo")
                }
            }
        }
    }
    
    init(details: Details){
        self.name = details.name
        self.birthDate = details.birthDate
        self.vaccineType = details.vaccineType
        self.vaccineOne = details.vaccineOne
        self.vaccineTwo = details.vaccineTwo
    }
    

    
    var name: String
    var birthDate: String
    var vaccineType: String
    var vaccineOne: String
    var vaccineTwo: String
}

struct AuthenticateModalQRView_Previews: PreviewProvider {
    static var previews: some View {
        //Injector.shared.viewFactory.authenticateModalQRView(details: ["Kale","05/05/1997","Moderna","04/29/2021","05/20/2021"])
        AuthenticateModalQRView(details: Details(name: "Kale", birthDate: "05/05/1997", vaccineType: "Moderna", vaccineOne: "04/29/2021", vaccineTwo: "05/20/2021"))
    }
}
