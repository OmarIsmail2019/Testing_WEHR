//
//  SideMenu.swift
//  We Hr
//
//  Created by MacBookPro on 12/05/2025.
//

import SwiftUI

struct SideMenuView: View {
    @Binding var isShowing: Bool
    @ObservedObject var navigationManager: NavigationManager
    
    var body: some View {
        ZStack (){
            // Overlay background
            Color.black.opacity(isShowing ? 0.3 : 0)
                .edgesIgnoringSafeArea(.all)
                .onTapGesture {
                    isShowing = false
                }
            
            // Side Menu Content
            HStack {
                Spacer()
                VStack(alignment: .trailing, spacing: 10) {
                    // Close Button
                    HStack(alignment: .center) {
                        Button(action: {
                            isShowing = false
                        }, label: {
                            Image(systemName: "xmark")
                                .foregroundColor(Color("primaryColor"))
                                .frame(width: 30, height: 50)
                        })
                        Spacer()
                        Text("القائمة")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(Color("primaryColor"))
                            .multilineTextAlignment(.center)
                            .frame(width: 65.0, height: 21.0, alignment: .center)
                        Spacer()
                       
                    }
                    .padding(.top, 30)
                    
                    Divider()
                    
                    // User Profile Section
                    HStack {
                        Spacer()
                        VStack(alignment: .trailing) {
                            Text("شادي عبد الله")
                                .font(.system(size: 14.0))
                                .foregroundColor(Color("primaryColor"))
                                .multilineTextAlignment(.trailing)
                            Text("shady.abdallah@te.eg")
                                .font(.system(size: 14.0))
                                .foregroundColor(Color("primaryColor"))
                                .multilineTextAlignment(.trailing)
                        }
                        Circle()
                            .frame(width: 60.0, height: 60.0)
                            .foregroundColor(Color(hex: 0xffc4b7e6))
                            .overlay {
                                Text("ش ع")
                                    .foregroundColor(Color(hex: 0xff59358c))
                            }
                    }
                    .padding(.horizontal , 5)
                    
                    Divider()
                        .padding(.vertical, 0)
                    
                    // Menu Items
                    ForEach(menuItems) { item in
                        Button(action: {
                            handleMenuItemTap(item.destination)
                        }) {
                            SideMenuRowView2(icon: item.icon, title: item.title)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                    
                    Spacer()
                }
                .frame(width: UIScreen.main.bounds.width * 0.7 , alignment: .leading)
                .background(Color.white)
                .edgesIgnoringSafeArea(.bottom)
            }
            .offset(x: isShowing ? 0 : UIScreen.main.bounds.width)
            .animation(.easeInOut(duration: 0.3), value: isShowing)
        }
        .edgesIgnoringSafeArea(.all)
    }
    
    private func handleMenuItemTap(_ destination: NavigationDestination) {
        if destination == .logout {
            // Handle logout logic here
            handleLogout()
        } else {
            navigationManager.navigate(to: destination)
            isShowing = false
        }
    }
    
    private func handleLogout() {
        // Add your logout logic here
        // For example: clear user data, navigate to login screen, etc.
        print("User logged out")
        isShowing = false
    }
}


let menuItems = NavigationDestination.allCases
    .filter { $0.title != nil && $0.icon != nil }
    .map { MenuItem(destination: $0) }

struct SideMenuRowView2: View {
    let icon: String
    let title: String
    
    var body: some View {
        HStack {
            Circle()
                .frame(width: 30 , height: 30)
                .foregroundColor(Color(.gray).opacity(0.3))
                .overlay{
                    Image(systemName: "chevron.left")
                        .foregroundColor(Color("primaryColor"))
                }
            Spacer()
            
            Text(title)
                .font(.system(size: 16))
                .foregroundColor(Color("primaryColor"))
            Image(icon)
                .foregroundColor(Color("primaryColor"))
                .frame(width: 24, height: 24)
           
          
           
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
    }
}

struct PlaceholderView: View {
    let title: String
    let navigationManager: NavigationManager

    
    var body: some View {
           VStack {
               HStack {
                   Spacer()
                   Button("الرئيسية") {
                       navigationManager.navigate(to: .home)
                   }
                   .padding()
               }
               
               Spacer()
               Text(title)
                   .font(.largeTitle)
                   .padding()
               Text("هذه الصفحة قيد التطوير")
                   .foregroundColor(.gray)
                   
               Spacer()
           }
       }
}
