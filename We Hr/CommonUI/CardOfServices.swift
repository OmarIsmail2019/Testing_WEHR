//
//  CardOfServices.swift
//  We Hr
//
//  Created by MacBookPro on 08/10/2025.
//

import Foundation
import SwiftUI

struct CardOfVoting: View {
    let title: String
    let action: () -> Void
    var isDownload : Bool = false
    var imageName : String? = nil
    @Environment(\.colorScheme) private var colorScheme
    
    var body: some View {
        Rectangle()
            .foregroundColor(.white)
            .frame(width: 343.0, height: 80.0)
            .background( Color(white: 1.0))
            .cornerRadius(10.0)
            .overlay(
                RoundedRectangle(cornerRadius: 10.0)
                    .inset(by: 0.5)
                    .stroke(Color(hex : 0x33959ca7).opacity(0.3), lineWidth: 1.0)
                    .overlay(
                        HStack {
                            Button (action: action){
                                if isDownload {
                                    HStack(spacing : 10) {
                                        Text("تحميل")
                                            .font(.subheadline)
                                        Image(systemName: "square.and.arrow.down")
                                            .font(.subheadline)
                                        
                                    }
                                    .padding(.all , 8)
                                    .background(Color("primaryColor"))
                                    .foregroundColor(.white)
                                    
                                } else {
                                    Image(systemName: "chevron.left")
                                        .foregroundColor(colorScheme == .light ? .black : Color.white)
                                        .font(.title2)
                                }
                                
                            }
                            
                            Spacer()
                            Text(title)
                                .font(.custom("Rubik-Bold", size: 24))
                                .bold()
                                .foregroundColor(colorScheme == .light ? Color.black : Color.white)
                            if let imageName = imageName  {
                                CustomeImageIndicator(image: imageName)
                            }
                        }
                            .padding()
                    )
            )
    }
}


struct CardofServicegView_Previews: PreviewProvider {
    static var previews: some View {
        CardOfVoting(title:"الأزياء", action: {})
    }
}
