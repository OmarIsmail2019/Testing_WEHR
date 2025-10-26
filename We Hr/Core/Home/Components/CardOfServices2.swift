//
//  CardOfServices.swift
//  We Hr
//
//  Created by MacBookPro on 10/05/2025.
//

import SwiftUI

struct ServiceItem2: View {
    let title: String
    let icon: String
    let action: () -> Void
    
    var body: some View {
        
        Button(action: action) {
            Image(icon)
                .resizable()
                .scaledToFit()
                .overlay{
                        Text(title)
                        .font(.callout)
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .lineLimit(2)
                            .padding(.top , 40)
                            .padding(.horizontal)
                            .frame(maxWidth: .infinity , alignment: .trailing)
                }
        }
        .frame(maxWidth: .infinity, maxHeight: 100)
        .frame(height: 100)
        .buttonStyle(PlainButtonStyle())
    }
}

struct CardOfServices_Previews: PreviewProvider {
    static var previews: some View {
        ServiceItem2(title: "Vote", icon: "vote" ,action: {})
    }
}
