//
//  CardOfMedical.swift
//  We Hr
//
//  Created by MacBookPro on 10/10/2025.
//

import SwiftUI

struct CardOfMedical: View {
    var action : () -> Void
    var image : String
    var title : String
    @State var  isOn  = true
    var body: some View {
        VStack(alignment: .trailing, spacing: 10) {
            Image(systemName: image)
                .foregroundColor(Color("primaryColor"))
                .font(.title)
                .bold()
            
            HStack {
                Image(systemName: "chevron.left")
                Text(title)
            }
            .font(.title3)
            .bold()
            .onTapGesture {
                action()
            }
        }
        .padding(20)
        .overlay(
            RoundedRectangle(cornerRadius: 5)
                .stroke(Color(hex : 0x33959ca7).opacity(0.3), lineWidth: 1)
        )
    }
}

struct CardOfMedical_Previews: PreviewProvider {
    static var previews: some View {
        CardOfMedical(action: {} , image: "heart" , title: "قائمة المفضلات")
    }
}


struct CheckboxToggleStyle: ToggleStyle {
  @Environment(\.isEnabled) var isEnabled
  let style: Style // custom param

  func makeBody(configuration: Configuration) -> some View {
    Button(action: {
      configuration.isOn.toggle() // toggle the state binding
    }, label: {
      HStack {
          configuration.label
        Image(systemName: configuration.isOn ? "checkmark.\(style.sfSymbolName)" : style.sfSymbolName)
              .imageScale(.large)
              .bold()
    
      }
    })
    .buttonStyle(PlainButtonStyle()) // remove any implicit styling from the button
    .disabled(!isEnabled)
  }

  enum Style {
    case square, circle

    var sfSymbolName: String {
      switch self {
      case .square:
        return "square"
      case .circle:
        return "circle"
      }
    }
  }
}
