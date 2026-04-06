//
//  ConsumerView.swift
//
//  Created by Kale Satta-Hutton
//

import SwiftUI

struct ConsumerView: View {
    
    var body: some View {
        VStack {
            Button(action: {
                showGenerateModalQRView = true
            }, label: {
                Label("Generate QRcode", systemImage: "qrcode")
            })
            .padding(.top, 10)
            .disabled(viewModel.QRLock)
            .accessibilityElement()
            .accessibilityIdentifier("Generate QRCode Button")
            .accessibilityLabel("Generate QRCode")
            .accessibility(addTraits: .isButton)
            .sheet(isPresented: $showGenerateModalQRView) {
                viewFactory.generateModalQRView(generatedString: viewModel.name+"|"+viewModel.quiccRepository.formatDateToString(date: viewModel.birthDate)+"|"+viewModel.vaccineType+"|"+viewModel.quiccRepository.formatDateToString(date: viewModel.vaccineOne)+"|"+viewModel.quiccRepository.formatDateToString(date: viewModel.vaccineTwo))
            }
            
            saveButton()
                .accessibilityElement()
                .accessibilityIdentifier("Save Button")
                .accessibilityLabel("Save Button")
                .accessibility(addTraits: .isButton)
                .padding(.all, 5)
            
            deleteButton()
                .accessibilityElement()
                .accessibilityIdentifier("Delete Button")
                .accessibilityLabel("Delete Button")
                .accessibility(addTraits: .isButton)
            
            Form {
                Section(header: Text("Name:")) {
                    HStack {
                        Image(systemName: "person.circle.fill").imageScale(.large)
                            .foregroundColor(.accentColor)
                        TextField("", text: $viewModel.name)
                            .font(.title)
                            .accessibilityIdentifier("name")
                    }
                }
                Section(header: Text("Date of birth:")) {
                    HStack {
                        Image(systemName: "calendar.circle.fill").imageScale(.large)
                            .foregroundColor(.accentColor)
                        DatePicker("", selection: $viewModel.birthDate, in: ...viewModel.setDate, displayedComponents: .date)
                            .datePickerStyle(WheelDatePickerStyle())
                            .font(.body)
                            .accessibilityIdentifier("birthDate")
                    }
                }
                Section(header: Text("Vaccine type: Moderna, Pfizer, etc")) {
                    HStack {
                        Image(systemName: "cross.case.fill").imageScale(.large)
                            .foregroundColor(.accentColor)
                        TextField("", text: $viewModel.vaccineType)
                            .font(.title)
                            .accessibilityIdentifier("vaccineType")
                    }
                }
                Section(header: Text("Date of first vaccine:")) {
                    HStack {
                        Image(systemName: "calendar.circle.fill").imageScale(.large)
                            .foregroundColor(.accentColor)
                        DatePicker("", selection: $viewModel.vaccineOne, in: ...viewModel.setDate, displayedComponents: .date)
                            .datePickerStyle(WheelDatePickerStyle())
                            .font(.body)
                            .accessibilityIdentifier("vaccineOne")
                    }
                }
                Section(header: Text("Date of second vaccine:")) {
                    HStack {
                        Image(systemName: "calendar.circle.fill").imageScale(.large)
                            .foregroundColor(.accentColor)
                        DatePicker("", selection: $viewModel.vaccineTwo, in: ...viewModel.setDate, displayedComponents: .date)
                            .datePickerStyle(WheelDatePickerStyle())
                            .font(.body)
                            .accessibilityIdentifier("vaccineTwo")
                    }
                }
            }
            .accessibilityIdentifier("User Form")
            .disabled(viewModel.formLock)
            .padding(.init(top: 5, leading: 5, bottom: 5, trailing: 5))
        }.navigationTitle("Consumer")
        .navigationBarTitleDisplayMode(.inline)
        
    }
    
    private func saveButton() -> some View {
        Button(action: {
            viewModel.saveChanges()
        }, label: {
            Label("Save User", systemImage: "person.crop.circle.fill.badge.plus")
        }).disabled(!viewModel.canSave)
    }
    
    private func deleteButton() -> some View {
        Button(action: {
            viewModel.deleteChanges()
        }, label: {
            Label("Delete User", systemImage: "person.crop.circle.fill.badge.minus")
        }).disabled(!viewModel.canDelete)
    }
    
    
    // MARK: Initialization
    init(viewModel: ConsumerViewModel, viewFactory: ViewFactory) {
        self.viewModel = viewModel
        self.viewFactory = viewFactory
    }
    
    // MARK: Properties
    @State private var showGenerateModalQRView = false
    @ObservedObject private var viewModel: ConsumerViewModel
    let viewFactory: ViewFactory
}

struct ConsumerView_Previews: PreviewProvider {
    static var previews: some View {
        Injector.shared.viewFactory.consumerView()
    }
}
