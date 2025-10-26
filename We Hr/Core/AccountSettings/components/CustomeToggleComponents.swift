//
//  CustomeToggleComponents.swift
//  We Hr
//
//  Created by MacBookPro on 07/07/2025.
//

import SwiftUI

struct CustomToggleRow: View {
    let title: String
    let subtitle: String
    @Binding var isOn: Bool
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        HStack {
            Toggle("", isOn: $isOn)
                .labelsHidden()
                .toggleStyle(SwitchToggleStyle(tint: colorScheme == .light ? Color("primaryColor") : Color("primaryColor")))
            
            Spacer()
            // العنوان والوصف يكونوا على اليمين
            VStack(alignment: .trailing, spacing: 8) {
                Text(title)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(colorScheme == .light ? .black : .white)
                
                Text(subtitle)
                    .font(.system(size: 13))
                    .foregroundColor(colorScheme == .light ? .gray : .gray.opacity(0.9))
                    .multilineTextAlignment(.trailing)
            }
        }
        .padding(.vertical, 12)
        .padding(.horizontal)
        .background(colorScheme == .light ? .white : .black)
    }
}
