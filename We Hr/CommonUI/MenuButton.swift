//
//  MenuButton.swift
//  We Hr
//
//  Created by MacBookPro on 24/08/2025.
//

import SwiftUI

struct MenuButton: View {
    let action: () -> Void
    let iconName: String
    let iconColor: Color
    let width : Double
    let height : Double
    let animationEnabled: Bool
    
    init(
        action: @escaping () -> Void,
        iconName: String = "line.3.horizontal",
        iconColor: Color = Color("primaryColor"),
        width: Double = 20,
        heigth : Double = 20,
        animationEnabled: Bool = true
    ) {
        self.action = action
        self.iconName = iconName
        self.iconColor = iconColor
        self.width = width
        self.height = heigth
        self.animationEnabled = animationEnabled
    }
    
    var body: some View {
        Button {
            if animationEnabled {
                withAnimation {
                    action()
                }
            } else {
                action()
            }
        } label: {
            Image(systemName: iconName)
                .resizable()
                .scaledToFill()
                .bold()
                .foregroundColor(iconColor)
               
        }
        .frame(width: width, height:height)
    }
}

