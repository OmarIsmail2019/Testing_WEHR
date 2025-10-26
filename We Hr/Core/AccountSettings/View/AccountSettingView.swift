//
//  AccountSettingView.swift
//  We Hr
//
//  Created by MacBookPro on 07/07/2025.
//

import SwiftUI

struct AccountSettingView: View {
    @State private var showGreeting = true
    @State private var notify1 = false
    @State private var notify2 = false
    @State private var notify3 = false
    @State private var notify4 = false
    @Environment(\.dismiss) var dismiss
    let navigationManager: NavigationManager
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        NavigationStack {
            VStack(alignment : .trailing){
                Divider()
                    .padding(.top , -40)
                Text("إعدادات الإشعارات")
                    .font(.system(size: 20 , weight: .bold, design: .rounded))
                    .foregroundColor(colorScheme == .light ? .black : .white)
                    .multilineTextAlignment(.leading)
                    .kerning(0.2)
                    .padding(.horizontal , 10)
                
                CustomToggleRow(
                    title: "التنبيهات",
                    subtitle: "إظهار الإشعارات الخاصة بلوريم إيبسوم هو ببساطة نص شكلي.",
                    isOn: $notify1
                )
                
                CustomToggleRow(
                    title: "الفوائد",
                    subtitle: "إظهار الإشعارات الخاصة بلوريم إيبسوم هو ببساطة نص شكلي.",
                    isOn: $notify2
                )
                
                CustomToggleRow(
                    title: "الاستبيان والاستطلاع",
                    subtitle: "إظهار الإشعارات الخاصة بلوريم إيبسوم هو ببساطة نص شكلي.",
                    isOn: $notify3
                )
                
                CustomToggleRow(
                    title: "الشبكة الطبية",
                    subtitle: "إظهار الإشعارات الخاصة بلوريم إيبسوم هو ببساطة نص شكلي.",
                    isOn: $notify4
                )
                Spacer()
            }
            .background(colorScheme == .light ? Color.gray.opacity(0.1) : .black)
            .toolbar{
                ToolbarItem(placement: .principal){
                    Text("إعدادات الحساب")
                        .foregroundColor(colorScheme == .light ? Color("primaryColor") : Color.white)
                        .font(.title2)
                        .fontWeight(.semibold)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        navigationManager.navigate(to: .home)
                    } label: {
                        Image(systemName: "chevron.right")
                            .foregroundColor(colorScheme == .light ? Color("primaryColor") : Color.white)
                            .font(.title3)
                            .fontWeight(.semibold)
                    }
                }
            }
        }
    }
}

struct AccountSettingView_Previews: PreviewProvider {
    static var previews: some View {
        AccountSettingView(navigationManager: NavigationManager())
    }
}


