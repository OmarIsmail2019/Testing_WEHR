//
//  AppRoot.swift
//  We Hr
//
//  Created by MacBookPro on 12/08/2025.
//

import Foundation
import SwiftUI

struct AppRootView: View {
    @StateObject private var navigationManager = NavigationManager()
    
    var body: some View {
        Group {
            switch navigationManager.currentView {
            case .home:
                HomeView(navigationManager: navigationManager)
            case .events:
               EventsView()
            case .voting:
                VotingView(navigationManager: navigationManager)
            case .accountSettings:
                AccountSettingView(navigationManager: navigationManager)
            case .medicalNetwork:
                MedicalNetwork(navigationManager: navigationManager)
            case .votingDetails :
                VotingDetailsView(navigationManager: navigationManager)
            case  .advantages
                , .surveys, .complaints:
                PlaceholderView(
                    title: navigationManager.currentView.title!,
                    navigationManager: navigationManager
                )
            case .logout:
                // Handle logout - could show login view or clear user data
                LoginView() // Assuming you have a LoginView
            case .notification:
                NotificationView(navigationManager: navigationManager)
            }
        }
    }
}
