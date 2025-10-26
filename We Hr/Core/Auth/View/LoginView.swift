//
//  LoginView.swift
//  We Hr
//
//  Created by MacBookPro on 07/05/2025.
//

import SwiftUI

struct LoginView: View {
    @State var userName : String = ""
    @State var userPass : String = ""
    var body: some View {
        GeometryReader { geometry in
            VStack (alignment: .trailing ){
                VStack (alignment: .trailing ){
                    Spacer()
                        .frame(height: geometry.size.height * 0.06)
                    Text("تسجيل الدخول")
                        .font(.system(size: 30 , weight: .bold , design: .rounded))
                        .foregroundColor(Color(hex: 0x962172))
                        .frame(width: .infinity , alignment: .trailing)
                        .padding(.top , geometry.size.height * 0.1)
                    
                    FloatingField(title: "اسم المستخدم", placeholder: "", text:  $userName)
                        .padding(.top , geometry.size.height * 0.03)
                    HStack(spacing:10){
                        Text("مثال: eg: XYZ@te.eg")
                            .foregroundColor(Color(hex: 0x962172))
                        Image("spam")
                            .resizable()
                            .frame(width: 20 , height: 20)
                    }
                    FloatingField(title: "كلمة السر", placeholder: "", text:  $userPass)
                        .padding(.top , geometry.size.height * 0.02)
                    
                    Button(action: {}, label: {
                        Text("تسجيل الدخول")
                            .foregroundColor(.white)
                            .font(.system(size: 18 , weight: .medium , design: .default))
                    })
                    .frame(maxWidth:geometry.size.width, maxHeight: geometry.size.height * 0.07)
                    .background(Color(hex: 0x962172))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .padding(.top , 20)
                    
                    Text("الشبكة الطبية للأسر والمعاشات")
                        .font(.system(size:20 , weight: .regular , design: .rounded))
                        .underline()
                        .foregroundColor(Color(hex: 0x962172))
                        .frame(maxWidth: .infinity , alignment: .center)
                        .padding(.top , geometry.size.height * 0.05)
                }
                .padding(.all , 4)
                
                Spacer()

                Image("bottom")
                    .resizable()
                    .scaledToFill()
                    .frame(width: geometry.size.width ,  height: geometry.size.height * 0.15)
            }
        }
        .edgesIgnoringSafeArea(.all)
    }
}

struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        LoginView()
    }
}
