//
//  We_HrApp.swift
//  We Hr
//
//  Created by MacBookPro on 03/05/2025.
//

import SwiftUI

@main
struct We_HrApp: App {
    @State private var showSplash = true
    
    init() {
           // Optional: إعداد الشكل العام للـ Navigation Bar
           let mainUIColor = UIColor(named: "primaryColor") ?? .systemRed
           let appearance = UINavigationBarAppearance()
           appearance.configureWithOpaqueBackground()
           appearance.backgroundColor = .white
           appearance.titleTextAttributes = [
               .foregroundColor: mainUIColor,
               .font: UIFont(name: "Rubik-Bold", size: 17) ?? UIFont.systemFont(ofSize: 17, weight: .bold)
           ]
           appearance.largeTitleTextAttributes = [
               .foregroundColor: mainUIColor,
               .font: UIFont(name: "Rubik-Bold", size: 20) ?? UIFont.systemFont(ofSize: 20, weight: .bold)
           ]
           
           UINavigationBar.appearance().standardAppearance = appearance
           UINavigationBar.appearance().scrollEdgeAppearance = appearance
       }

    var body: some Scene {
        WindowGroup {
            if showSplash {
                SplashView(isActive: $showSplash)
            } else {
                DropDownView()
            }
        }
    }
}
