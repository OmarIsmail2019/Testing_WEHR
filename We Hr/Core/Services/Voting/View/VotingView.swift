//
//  VotingView.swift
//  We Hr
//
//  Created by MacBookPro on 18/08/2025.
//

import SwiftUI

struct VotingView: View {
    @ObservedObject var navigationManager: NavigationManager
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        NavigationStack {
            ZStack {
                Color(colorScheme == .light ? .lightText : .black)
                    .ignoresSafeArea()
                VStack(spacing : 20) {
                    ForEach(0..<5) { index in
                        CardOfVoting2(title: "انتخابات عيد الأم", action: {
                            navigationManager.navigate(to: .votingDetails)
                        })
                    }
                    Spacer()
                }
            }
               .toolbar{
                ToolbarItem(placement: .principal) {
                    Text("التصويت")
                        .foregroundColor(colorScheme == .light ? Color("primaryColor") : Color.white)
                        .font(.title2)
                        .fontWeight(.semibold)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        navigationManager.navigate(to: .home)
                    } label: {
                        Image(systemName: "chevron.right")
                            .foregroundColor(colorScheme == .light ? Color("primaryColor") : Color.white)
                            .font(.title3)
                            .fontWeight(.semibold)
                    }
                }
            }
        }
    }
    
    @ViewBuilder
    private func CardOfVoting2(title : String  , action: @escaping () -> Void , isDownload : Bool = false) -> some View {
        Rectangle()
            .foregroundColor(colorScheme == .light ? .white : Color.gray.opacity(0.1))
            .frame(width: 343.0, height: 80.0)
            .background(colorScheme == .light ? Color.white : Color.gray.opacity(0.2))
            .cornerRadius(2.0)
            .overlay(
                RoundedRectangle(cornerRadius: 2.0)
                    .inset(by: 0.5)
                    .stroke(colorScheme == .light ? Color(.lightGray) : Color(.white), lineWidth: 1.0)
                    .overlay{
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
                                .bold()
                                .font(.title3)
                                .foregroundColor(colorScheme == .light ? Color.black : Color.white)
                        }
                        .padding()
                    }
            )
    }
}

struct VotingView_Previews: PreviewProvider {
    static var previews: some View {
        VotingView(navigationManager: NavigationManager())
    }
}


