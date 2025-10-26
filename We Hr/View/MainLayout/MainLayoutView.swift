////
////  MainLayoutView.swift
////  We Hr
////
////  Created by MacBookPro on 08/07/2025.
////
//
//import SwiftUI
//
//struct MainLayoutView: View {
//    @State private var isMenuOpen = false
//        @State private var selectedMenuItem: MenuItem? = nil
//        
//        // Define all your Menu Items here
//        let menuItems: [MenuItem] = [
//            MenuItem(icon: "homeSide", title: "الرئيسية", destination: AnyView(HomeView())),
//            MenuItem(icon: "advSide", title: "المزايا", destination: AnyView(Text("مزايا"))),
//            MenuItem(icon: "votesSide", title: "التصويت", destination: AnyView(Text("التصويت"))),
//            MenuItem(icon: "schedulSide", title: "الأحداث", destination: AnyView(Text("الأحداث"))),
//            MenuItem(icon: "medicalSide", title: "الشبكة الطبية", destination: AnyView(Text("الشبكة الطبية"))),
//            MenuItem(icon: "stepianSide", title: "الإستبيان والاستطلاع", destination: AnyView(Text("الاستبيان"))),
//            MenuItem(icon: "prolemSide", title: "الشكاوي", destination: AnyView(Text("الشكاوي"))),
//            MenuItem(icon: "settingSide", title: "إعدادات الحساب", destination: AnyView(Text("الإعدادات"))),
//            MenuItem(icon: "logout", title: "تسجيل الخروج", destination: AnyView(EmptyView()))
//        ]
//        
//        var body: some View {
//            NavigationStack {
//                
//                ZStack {
//                    VStack(spacing: 0) {
//                        // Header bar with menu button
////                        HStack {
////                            Button {
////                                withAnimation {
////                                    isMenuOpen.toggle()
////                                }
////                            } label: {
////                                Image(systemName: "line.horizontal.3")
////                                    .font(.title)
////                            }
////                            .padding()
////
////                            Spacer()
////
////                            Text(selectedMenuItem?.title ?? "الرئيسية")
////                                .font(.headline)
////                                .padding()
////
////                            Spacer()
////
////                            Spacer()
////                                .frame(width: 44) // to balance the back button space
////                        }
////                        .background(Color.gray.opacity(0.1))
////
////                        Divider()
//
//                        // Display selected view
//                        Group {
//                            if let selected = selectedMenuItem {
//                                selected.destination
//                            } else {
//                                HomeView()
//                            }
//                        }
//                        .frame(maxWidth: .infinity, maxHeight: .infinity)
//                    }
//
//                    // Side menu
//                    if isMenuOpen {
//                        SideMenuView(menuItems: menuItems, isShowing: $isMenuOpen, selectedMenuItem: $selectedMenuItem)
//                    }
//                }
//                .toolbar{
//                    ToolbarItem(placement:.navigationBarTrailing) {
//                        Button {
//                            withAnimation {
//                                isMenuOpen.toggle()
//                            }
//                        }label: {
//                            Image("menu")
//                                .resizable()
//                                .scaledToFill()
//                                
//                        }
//                        .frame(maxWidth: UIScreen.main.bounds.size.width * 0.1 , maxHeight: UIScreen.main.bounds.size.height * 0.1)
//                    }
//                }
//            }
//        }
//}
//
//struct MainLayoutView_Previews: PreviewProvider {
//    static var previews: some View {
//        MainLayoutView()
//    }
//}
