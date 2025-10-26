//
//  NavigationManager.swift
//  We Hr
//
//  Created by MacBookPro on 12/08/2025.
//

import Foundation

class NavigationManager: ObservableObject {
    @Published var currentView: NavigationDestination = .home
    @Published private var navigationStack: [NavigationDestination] = [.home]
       
       var canGoBack: Bool {
           return navigationStack.count > 1
       }
       
       var previousView: NavigationDestination? {
           guard navigationStack.count > 1 else { return nil }
           return navigationStack[navigationStack.count - 2]
       }
       
       func navigate(to destination: NavigationDestination) {
           // Don't add the same destination twice in a row
           guard currentView != destination else { return }
           
           // Special handling for home - clear stack and start fresh
           if destination == .home {
               navigationStack = [.home]
           } else {
               navigationStack.append(destination)
           }
           
           currentView = destination
       }
       
       func goBack() {
           guard canGoBack else { return }
           
           // Remove current view from stack
           navigationStack.removeLast()
           
           // Set current view to the previous one
           if let lastView = navigationStack.last {
               currentView = lastView
           }
       }
       
       func goBackTo(_ destination: NavigationDestination) {
           guard let index = navigationStack.firstIndex(of: destination) else { return }
           
           // Remove all views after the target destination
           navigationStack = Array(navigationStack.prefix(index + 1))
           currentView = destination
       }
       
       func replaceCurrentWith(_ destination: NavigationDestination) {
           guard !navigationStack.isEmpty else {
               navigate(to: destination)
               return
           }
           
           navigationStack[navigationStack.count - 1] = destination
           currentView = destination
       }
       
       func clearStackAndNavigate(to destination: NavigationDestination) {
           navigationStack = [destination]
           currentView = destination
       }
       
       // Debug helper
       func printNavigationStack() {
           print("Navigation Stack: \(navigationStack.map { $0.title })")
           print("Current View: \(String(describing: currentView.title))")
       }
}

enum NavigationDestination: CaseIterable {
    case home
    case advantages
    case voting
    case events
    case medicalNetwork
    case surveys
    case complaints
    case accountSettings
    case logout
    case notification
    case votingDetails
    
    var title: String? {
        switch self {
        case .home: return "الرئيسية"
        case .advantages: return "المزايا"
        case .voting: return "التصويت"
        case .events: return "الأحداث"
        case .medicalNetwork: return "الشبكة الطبية"
        case .surveys: return "الإستبيان والاستطلاع"
        case .complaints: return "الشكاوي"
        case .accountSettings: return "إعدادات الحساب"
        case .logout: return "تسجيل الخروج"
        case .notification: return nil
        case .votingDetails : return nil
        }
    }
    
    var icon: String? {
        switch self {
        case .home: return "homeSide"
        case .advantages: return "advSide"
        case .voting: return "votesSide"
        case .events: return "schedulSide"
        case .medicalNetwork: return "medicalSide"
        case .surveys: return "stepianSide"
        case .complaints: return "prolemSide"
        case .accountSettings: return "settingSide"
        case .logout: return "logout"
        case .notification: return nil
        case .votingDetails: return nil
        }
    }
}
