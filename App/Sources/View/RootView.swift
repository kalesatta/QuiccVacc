//
//  SwiftUIView.swift
//
//  Created by Kale Satta-Hutton
//

import SwiftUI

struct RootView: View {
    var body: some View {
        TabView {
            ForEach(Tab.allCases) { tab in
                tab.body()
            }
        }
    }

    private enum Tab: CaseIterable, Identifiable {
        //Based on Charles Augustine's Summer 2021 LumberCart application
        case consumer
        case business

        // MARK: Identifiable
        var id: Self { self }

        // MARK: Properties
        func body() -> some View {
            NavigationView {
                switch self {
                case .consumer:
                    Injector.shared.viewFactory.consumerView()
                case .business:
                    Injector.shared.viewFactory.businessView()
                }
            }.tabItem {
                Label(title, systemImage: imageName)
            }.accessibilityIdentifier(title)
        }

        var title: String {
            let result: String
            switch self {
            case .consumer: result = "Consumer"
            case .business: result = "Business"
            }

            return result
        }

        var imageName: String {
            let result: String
            switch self {
            case .consumer: result = "person.crop.rectangle.fill"
            case .business: result = "bag.fill"
            }

            return result
        }
    }
}


struct RootView_Previews: PreviewProvider {
    static var previews: some View {
        Injector.shared.viewFactory.rootView()
    }
}
