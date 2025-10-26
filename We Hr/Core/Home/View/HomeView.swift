//
//  HomeView.swift
//  We Hr
//
//  Created by MacBookPro on 08/05/2025.
//

import SwiftUI

struct HomeView: View {
    let columns = [
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10)
    ]
    @State private var presentSideMenu = false
    @ObservedObject var navigationManager: NavigationManager
    
    var body: some View {
        ZStack {
            GeometryReader { geometry in
                VStack {
                    ZStack {
                        Image("backColor")
                            .resizable()
                            .scaledToFill()
                            .frame(height: geometry.size.height * 0.35)
                            .overlay {
                                VStack(alignment: .center) {
                                    HStack {
                                        Button {
                                            navigationManager.navigate(to: .notification)
                                        } label: {
                                            Image("notifications")
                                                .resizable()
                                                .scaledToFill()
                                                .frame(maxWidth: geometry.size.width * 0.06, maxHeight: geometry.size.height * 0.01)
                                        }
                                        Spacer()
                                        Button {
                                            withAnimation {
                                                presentSideMenu = true
                                            }
                                        } label: {
                                            Image(systemName: "line.3.horizontal")
                                                .resizable()
                                                .scaledToFill()
                                                .foregroundColor(.white)
                                                .frame(maxWidth: geometry.size.width * 0.06, maxHeight: geometry.size.height * 0.01)
                                        }
                                    }
                                    .padding(.horizontal, geometry.size.height * 0.01)
                                    
                                    Text("مرحبا بك شادي")
                                        .foregroundColor(.white)
                                        .font(.system(size: 24, weight: .bold))
                                        .padding(.top, geometry.size.height * 0.03)
                                        .frame(maxWidth: .infinity, alignment: .trailing)
                                    
                                    Image("slider")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: geometry.size.width * 0.91, height: geometry.size.height * 0.06)
                                        .padding(.top, geometry.size.height * 0.06)
                                }
                                .padding(.horizontal, geometry.size.width * 0.04)
                            }
                    }
                    .padding(.bottom, 20)
                    
                    Text("الخدمات")
                        .foregroundColor(.black)
                        .font(.system(size: 25, weight: .regular))
                        .frame(maxWidth: .infinity, alignment: .trailing)
                        .padding(.trailing, 20)
                    
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 20) {
                            ServiceItem2(title: "الأحداث", icon: "newly") {
                                navigationManager.navigate(to: .events)
                            }
                            ServiceItem2(title: "التصويت", icon: "vote") {
                                navigationManager.navigate(to: .voting)
                            }
                            ServiceItem2(title: "الشبكة الطبية", icon: "medical") {
                                navigationManager.navigate(to: .medicalNetwork)
                            }
                            ServiceItem2(title: "المزايا", icon: "advant") {
                                navigationManager.navigate(to: .advantages)
                            }
                            ServiceItem2(title:  "الإستبيان والأستطلاع" , icon: "problem") {
                                navigationManager.navigate(to: .complaints)
                            }
                            ServiceItem2(title:  "الشكاوي", icon: "information") {
                                navigationManager.navigate(to: .surveys)
                            }
                        }
                    }
                    .padding(.top, 0)
                    .padding(.horizontal)
                }
            }
            .blur(radius: presentSideMenu ? 2 : 0) // Add blur when menu is open
                         .animation(.easeInOut(duration: 0.3), value: presentSideMenu)
            
            
            if presentSideMenu {
                SideMenuView(isShowing: $presentSideMenu, navigationManager:
                                navigationManager)
            }
        }
        .ignoresSafeArea()
        .background(Color.white)
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView(navigationManager: NavigationManager())
    }
}
