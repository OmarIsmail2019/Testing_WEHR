//
//  CustDropdownMenu.swift
//  We Hr
//
//  Created by MacBookPro on 08/10/2025.
//

import Foundation
import SwiftUI

let dropDownOptions2 = [
    "القاهرة",
    "الجيزة",
    "القليوبية",
    "الاسكندرية"
]

struct DropDownView : View {
    @State var selectOpt : String? = nil
    
    var body: some View {
        ZStack {
            Color.white.opacity(0.8).edgesIgnoringSafeArea(.all)
            VStack (alignment: .trailing, spacing: 5 ){
                Text("المحافظة")
                    .foregroundColor(Color(hex: 0x585858))
                    .font(.title2)
                
                DropDownPicker(selection: $selectOpt, options: dropDownOptions2)
            }
            .padding()
        }
        .onChange(of: selectOpt) { newValue in
            if let selected = newValue {
                print("✅ Selected option:", selected)
            }
        }
    }
}


struct DropDownView_Previews: PreviewProvider {
    static var previews: some View {
        DropDownView()
    }
}


enum DropDownPickerPosition {
    case top
    case bottom
}


struct DropDownPicker: View {
    @Binding var selection: String?
    var options: [String]
    var position: DropDownPickerPosition = .bottom
    var maxWidth: CGFloat = .infinity
    @State private var isDropVisible = false
    @SceneStorage("drop_zindex") private var zIndex = 1000.0
    
    var body: some View {
        GeometryReader { geo in
            mainContent(in: geo)
        }
        .frame(width: maxWidth, height: 50)
        .zIndex(zIndex)
    }
}

private extension DropDownPicker {
    func mainContent(in geo: GeometryProxy) -> some View {
        VStack(spacing: 0) {
            if position == .top && isDropVisible {
                optionListView()
            }
            
            triggerButton()
            
            if position == .bottom && isDropVisible {
                optionListView()
            }
        }
        .background(Color.white)
        .cornerRadius(10)
        .shadow(radius: 5)
        .frame(height: geo.size.height, alignment: position == .top ? .bottom : .top)
    }
    
    func triggerButton() -> some View {
        HStack {
            Image(systemName: position == .top ? "chevron.up" : "chevron.down")
                .font(.title3)
                .foregroundColor(.gray)
                .rotationEffect(.degrees(isDropVisible ? -180 : 0))
                .animation(.easeInOut(duration: 0.2), value: isDropVisible)
            Spacer()
            
            Text(selection ?? "اختار")
                .foregroundColor(selection != nil ? .black : .gray)
                .font(.headline)
                .padding(10)
        }
        .padding(.horizontal, 15)
        .frame(height: 50)
        .background(Color(UIColor.systemBackground))
        .contentShape(Rectangle())
        .onTapGesture {
            withAnimation(.easeIn) {
                isDropVisible.toggle()
                zIndex += 1
            }
        }
        .cornerRadius(10)
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.gray.opacity(0.5), lineWidth: 1)
        )
    }
    
    func optionListView() -> some View {
        VStack(spacing: 0) {
            ForEach(options, id: \.self) { option in
                optionRow(option)
            }
        }
        .transition(.scale)
        .zIndex(1)
    }
    
    func optionRow(_ option: String) -> some View {
        HStack {
            Image(systemName: "checkmark")
                .opacity(selection == option ? 1 : 0)
            Spacer()
            
            Text(option)
                .font(.subheadline)
                .foregroundColor(selection == option ? Color.blue : Color.black)
        }
        .frame(height: 40)
        .padding(.horizontal, 15)
        .contentShape(Rectangle())
        .onTapGesture {
            withAnimation(.easeInOut) {
                selection = option
                isDropVisible.toggle()
            }
        }
        .background(selection == option ? Color.blue.opacity(0.1) : Color.clear)
        .cornerRadius(5)
    }
}

