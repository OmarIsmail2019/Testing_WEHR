//
//  SideMenuModel.swift
//  We Hr
//
//  Created by MacBookPro on 21/07/2025.
//

import Foundation
import SwiftUI


struct MenuItem2: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let destination : NavigationDestination
}


struct MenuItem: Identifiable {
    let id = UUID()
    let destination: NavigationDestination
    
    var icon: String { destination.icon! }
    var title: String { destination.title! }
}
