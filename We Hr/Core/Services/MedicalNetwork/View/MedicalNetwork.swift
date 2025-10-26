//
//  MedicalNetwork.swift
//  We Hr
//
//  Created by MacBookPro on 24/08/2025.
//

import SwiftUI

struct MedicalNetwork: View {
    @ObservedObject var navigationManager: NavigationManager
    @Environment(\.colorScheme) var colorScheme
    @State private var presentSideMenu = false
    let columns = [
         GridItem(.flexible() , spacing: 5),
         GridItem(.flexible() , spacing: 5)
     ]

    var body: some View {
//        NavigationStack {
            ZStack {
                VStack(alignment: .trailing) {
                    HStack {
                        Spacer()
                        Text("الشبكة الطبية")
                            .foregroundColor(colorScheme == .light ? Color("primaryColor") : .white)
                            .font(.title2)
                            .bold()
                        Spacer()
                        MenuButton(
                            
                            action: {
                            presentSideMenu = true
                            
                        } ,
                            iconColor: colorScheme == .light ? Color( "primaryColor") : .white,
                            animationEnabled: true
                    )
                    }
                    .padding(.top, 5)
                    .padding(.bottom , 40)
                    .padding(.trailing , 10)
                    Divider()
                        .foregroundColor(.red)
                        .padding(.top , -30)
                    
                    Image("poster")
                        .resizable()
                        .scaledToFill()
                        .frame(height: 60)
                        .padding(.vertical , 30)
                   
                    Text("الخدمات الطبية")
                        .foregroundColor(colorScheme == .light ? Color(.black) : Color.white)
                        .font(.title2)
                        .padding(.horizontal , 20)
                        .padding(.vertical , 10)
                    
                    LazyVGrid(columns: columns,spacing: 10, content: {
                        CardOfMedicalService(imagePath: "group1717", title: "الشبكة الطبية\n(المصرية للاتصالات)")
                        CardOfMedicalService(imagePath: "group1729", title: "جلوب ميد\n(تي أي داتا)")
                        CardOfMedicalService(imagePath: "group1716", title: "المعلومات الطبية")
                    
                    })
                    Spacer()
                }
                .blur(radius: presentSideMenu ? 2 : 0) // Add blur when menu is open
                             .animation(.easeInOut(duration: 0.3), value: presentSideMenu)
                
                if presentSideMenu {
                    SideMenuView(isShowing: $presentSideMenu, navigationManager:
                        navigationManager)
                }
                
            }
            .background(colorScheme == .light ? .white : Color.gray.opacity(0.7))
            .toolbar {
                if !presentSideMenu {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button {
                            navigationManager.navigate(to: .notification)
                        } label: {
                            Image(systemName: "bell")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 20 , height: 20)
                                .foregroundColor(colorScheme == .light ? Color("primaryColor") : .white)
                        }
                    }
                    ToolbarItem(placement: .principal) {
                        Text("الشبكة الطبية")
                            .foregroundColor(colorScheme == .light ? Color("primaryColor") : .white)
                            .font(.title2)
                            .bold()
                    }
                    ToolbarItem(placement: .navigationBarTrailing) {
                        MenuButton(
                            
                            action: {
                            presentSideMenu = true
                            
                        } ,
                            iconColor: colorScheme == .light ? Color( "primaryColor") : .white,
                            animationEnabled: true
                    )
                    }
                }
            }
//        }
    }
    
    @ViewBuilder
    private func CardOfMedicalService(imagePath : String , title : String) -> some View {
        Image(imagePath)
            .overlay{
                Text(title)
                    .foregroundColor(.white)
                    .font(.subheadline)
                    .bold()
                    .frame(maxWidth: .infinity , alignment: .center)
                    .padding(.all , 12)
            }
    }
}

struct MedicalNetwork_Previews: PreviewProvider {
    static var previews: some View {
        MedicalNetwork(navigationManager: NavigationManager())
    }
}
