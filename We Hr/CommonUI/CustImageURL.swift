//
//  CustImageURL.swift
//  We Hr
//
//  Created by MacBookPro on 11/10/2025.
//

import Foundation
import SwiftUI

struct CustomeImageIndicator: View {
    var image: String
    
    var body: some View {
        AsyncImage(
            url: URL(string: image),
            transaction: Transaction(
                animation: .spring(
                    response: 0.5,
                    dampingFraction: 0.65,
                    blendDuration: 0.025
                )
            )
        ) { phase in
            switch phase {
            case .success(let asyncImage):
                asyncImage
                    .resizable()
                    .frame(width: 40 , height: 40)
                    .cornerRadius(10)
                    

            case .failure(_):
                Image(systemName: "ant.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40 , height: 40)
                    .cornerRadius(10)
                   

            case .empty:
                ProgressView()
            @unknown default:
                ProgressView()
            }
        }
    }
}
