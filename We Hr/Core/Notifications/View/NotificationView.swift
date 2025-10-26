//
//  NotificationView.swift
//  We Hr
//
//  Created by MacBookPro on 21/07/2025.
//

import SwiftUI

struct NotificationView: View {
    @Environment(\.dismiss) var dismiss
    let navigationManager: NavigationManager
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        NavigationStack {
            VStack(spacing:20) {
                Divider()
                    .padding(.top , -30)
                Spacer()
                Image("emptyNoti")
                    .resizable()
                    .scaledToFit()
                
                Text("عفواً لا يوجد إشعارات")
                    .foregroundColor(colorScheme == .light ? .black : .white)
                    .font(.title2)
                
                Text("لوريم إيبسوم هو ببساطة نص شكلي ويُستخدم في صناعات المطابع ودور النشر.")
                    .multilineTextAlignment(.center)
                    .foregroundColor(Color(hex: 0xFF959595))
                    .frame(width: .infinity , height: 70)
                    .padding()
                Spacer()
                   
            }
            .toolbar{
                ToolbarItem(placement: .principal) {
                    Text("الإشعارات")
                        .foregroundColor(Color("primaryColor"))
                        .font(.title2)
                        .fontWeight(.semibold)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        navigationManager.navigate(to: .home)
                    } label: {
                        Image(systemName: "chevron.right")
                            .foregroundColor(Color("primaryColor"))
                            .font(.title3)
                            .fontWeight(.semibold)
                    }
                }
            }
        }
    }
}

struct NotificationView_Previews: PreviewProvider {
    static var previews: some View {
        NotificationView(navigationManager: NavigationManager())
    }
}
