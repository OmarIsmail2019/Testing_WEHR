//
//  SplashView.swift
//  We Hr
//
//  Created by MacBookPro on 07/05/2025.
//

import SwiftUI

struct SplashView: View {
    @State private var scale: CGFloat = 0.3
    @State private var opacity: Double = 0.5
    @Binding var isActive: Bool
    var body: some View {
//        group_920
//        group_921
//        image_6
        GeometryReader { geometry in
            VStack{
                Image("top")
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth:  .infinity , maxHeight: geometry.size.height * 0.15)
                Spacer()
                Image("logo")
                    .resizable()
                   .scaledToFit()
                   .frame(width: geometry.size.width * 0.5, height: geometry.size.height * 0.2)
                   .scaleEffect(scale)
                   .opacity(opacity)
                   .onAppear {
                       withAnimation(.easeInOut(duration:3)) {
                           self.scale = 2.0
                           self.opacity = 1.0
                       }
                       // Wait, then hide splash
                       DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                           withAnimation {
                               self.isActive = false
                           }
                       }
                   }
                Spacer()
                Image("bottom")
                    .resizable()
                    .scaledToFill()
                    .frame(width: geometry.size.width ,  height: geometry.size.height * 0.15)
           }
            .frame(maxWidth: geometry.size.width, maxHeight:  geometry.size.height)
            .background(Color.white)
        }
        .edgesIgnoringSafeArea(.all)
    }
}
