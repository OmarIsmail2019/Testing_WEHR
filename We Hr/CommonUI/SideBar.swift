//
//  SideBar.swift
//  We Hr
//
//  Created by MacBookPro on 12/05/2025.
//

import SwiftUI

// Side Menu Row Component
struct SideMenuRowView: View {
    let icon: String
    let title: String
//    let destination : AnyView
    
    var body: some View {
                HStack {
                  Circle()
                        .frame(width: 30 , height: 30)
                        .foregroundColor(.gray.opacity(0.3))
                        .overlay{
                            Image(systemName: "chevron.left")
                                .fontWeight(.bold)
                                .foregroundColor(Color("primaryColor"))
                                .frame(width: 30 , height: 30)
                        }
                        
                    Spacer()
                    Text(title)
                        .foregroundColor(.black)
                        .font(.system(size: 16))
                    
                    Image(icon)
                        .foregroundColor(.black)
                        .frame(width: 30)
                }
        .padding(.horizontal , 15)
        .padding(.vertical , 5)
    }
}


struct SideMenuRowView_Previews: PreviewProvider {
    static var previews: some View {
        SideMenuRowView(icon: "", title: "" )
    }
}

