//
//  VotingDetailsView.swift
//  We Hr
//
//  Created by MacBookPro on 26/08/2025.
//

import SwiftUI

struct VotingDetailsView: View {
    @ObservedObject var navigationManager: NavigationManager
    @State private var showingCandidateDetails: Bool = false
    @State private var selectedCandidateForDetails: Candidate? = nil
    @State private var showingAlertDialog: Bool = false
    @State private var selectedCandidateForVoting: Candidate? = nil // Added this
    
    @State private var candidates = [
        Candidate(id: 0, name: "ماما وفاء", description: "نموذج لام مثالية مع ابنائها ونشاطها في مجالات التطوع والتعليم", imageName: "mother1"),
        Candidate(id: 1, name: "ماما حنان", description: "نموذج لام مثالية مع ابنائها ونشاطها في مجالات التطوع والتعليم", imageName: "mother2"),
        Candidate(id: 2, name: "ماما سامي", description: "نموذج لام مثالية مع ابنائها ونشاطها في مجالات التطوع والتعليم", imageName: "mother3"),
        Candidate(id: 3, name: "ماما سلوى", description: "نموذج لام مثالية مع ابنائها ونشاطها في مجالات التطوع والتعليم", imageName: "mother4")
    ]
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        NavigationStack {
            ZStack {
                VStack(spacing: 0) {
                    Divider()
                        .foregroundColor(colorScheme == .light ? Color("primaryColor") : Color.white)
                        .padding(.top, 10)
                    
                    // Candidates List
                    List(Array(candidates.enumerated()), id: \.offset) { index, candidate in
                        CandidateCardView(
                            candidate: candidate,
                            onDetailsPressed: {
                                selectedCandidateForDetails = candidate
                                showingCandidateDetails = true
                                print("Candidate at index \(index): \(candidate)")
                            },
                            showDialog: {
                                selectedCandidateForVoting = candidate // Fixed: Set the candidate for voting
                                showingAlertDialog = true
                            }
                        )
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color.clear)
                        .listRowInsets(EdgeInsets(top: 7.5, leading: 20, bottom: 7.5, trailing: 20))
                    }
                    .listStyle(.plain)
                    .padding(.top, 20)
                }
            }
            .background(
                colorScheme == .light ? Color.gray.opacity(0.1) : Color.black
            )
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("انتخابات عيد الأم")
                        .foregroundColor(colorScheme == .light ? Color("primaryColor") : Color.white)
                        .font(.title2)
                        .fontWeight(.semibold)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        navigationManager.goBack()
                    } label: {
                        Image(systemName: "chevron.right")
                            .foregroundColor(colorScheme == .light ? Color("primaryColor") : Color.white)
                            .font(.title3)
                            .fontWeight(.semibold)
                    }
                }
            }
        }
        .sheet(isPresented: $showingCandidateDetails) {
            if let candidate = selectedCandidateForDetails {
                CandidateDetailsModal(candidate: candidate, isButton: {})
            }
        }
        .alert("تأكيد الترشيح", isPresented: $showingAlertDialog) {
            Button("لا", role: .cancel) {
                selectedCandidateForVoting = nil // Clear selection on cancel
            }
            Button("نعم") {
                handleVoteConfirmation() // Handle the actual voting logic
            }
        } message: {
            if let candidate = selectedCandidateForVoting {
                Text("هل أنت متأكد من التصويت لـ \(candidate.name ?? "هذا المرشح")؟ هذا الإجراء لا يمكن الرجوع عنه.")
            } else {
                Text("هل أنت متأكد من التصويت لهذا المرشح؟ هذا الإجراء لا يمكن الرجوع عنه.")
            }
        }
    }
    
    // MARK: - Helper Methods
    private func handleVoteConfirmation() {
        guard let candidate = selectedCandidateForVoting else { return }
        
        // Add your voting logic here
        print("Vote confirmed for: \(candidate.name ?? "Unknown")")
        
        // Example: Save vote to UserDefaults or send to server
        // UserDefaults.standard.set(candidate.id, forKey: "selectedCandidate")
        
        // Show success message or navigate
        // You might want to show a success alert or navigate to results
        
        // Clear selection
        selectedCandidateForVoting = nil
    }
}



struct CandidateCardView: View {
    let candidate: Candidate
    let onDetailsPressed: () -> Void
    let showDialog : () -> Void
    @Environment(\.colorScheme) var colorScheme
    
    
    var body: some View {
        HStack(spacing: 5) {
            VStack(alignment: .trailing, spacing: 8) {
                Text(candidate.name ?? "")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(colorScheme == .light ? .black : .white)
                    .multilineTextAlignment(.trailing)
                
                Text(candidate.description ?? "")
                    .font(.system(size: 14))
                    .foregroundColor(colorScheme == .light ? Color.gray : Color.white.opacity(0.7))
                    .multilineTextAlignment(.trailing)
                    .lineLimit(3)
                
                HStack(spacing: 5) {
                    
                    Button("ترشيح") {
                        showDialog()
                    }
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 8)
                    .background(Color(red: 0.7, green: 0.3, blue: 0.6))
                    .cornerRadius(6)
                    Spacer()
                    
                    Button("تفاصيل عن المرشحة") {
                        onDetailsPressed()
                    }
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(colorScheme == .light ? Color("primaryColor") : Color.purple)
                    .underline(true, color: colorScheme == .light ? Color("primaryColor") : Color.purple)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 8)
                }
            }
            
            Spacer()
            
            // Candidate Image
            AsyncImage(url: URL(string: "https://picsum.photos/80/80?random=\(String(describing: candidate.id))")) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
            }
            .frame(width: 100, height: 100)
            .clipShape(RoundedRectangle(cornerRadius: 8))
        }
        .padding(16)
        .background(colorScheme == .light ? Color.white : Color.gray.opacity(0.5))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.08), radius: 4, x: 0, y: 2)
        .buttonStyle(PlainButtonStyle())
    }
}

struct CandidateDetailsModal: View {
    let candidate: Candidate
    @Environment(\.presentationMode) var presentationMode
    let isButton : () -> Void
    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()
            VStack(spacing: 0) {
                // Header
                HStack {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                    
                    Text(candidate.name ?? "")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.black)
                    
                    Spacer()
                    
                    // Invisible spacer for centering
                    Color.clear
                        .frame(width: 24, height: 24)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 16)
                
                Divider()
                
                ScrollView {
                    VStack(alignment: .trailing, spacing: 15) {
                        // Description text
                        Text("لوريم إيبسوم(Lorem Ipsum) هو ببساطة نص شكلي (بمعنى أن الغاية في الشكل وليس المحتوى) ويُستخدم في صناعات المطابع ودور النشر. كان لوريم إيبسوم ولايزال المعيار للنص الشكلي منذ القرن الخامس عشر عندما قامت مطبعة مجهولة برص مجموعة من الأحرف بشكل عشوائي.")
                            .font(.system(size: 16))
                            .foregroundColor(.black)
                            .multilineTextAlignment(.trailing)
                            .lineSpacing(4)
                        
                        // Video placeholder
                        ZStack {
                            Rectangle()
                                .fill(Color.gray.opacity(0.2))
                                .frame(height: 200)
                                .cornerRadius(12)
                            
                            Button(action: {
                                // Play video action
                            }) {
                                Image(systemName: "play.fill")
                                    .font(.system(size: 40))
                                    .foregroundColor(.white)
                                    .background(
                                        Circle()
                                            .fill(Color.black.opacity(0.6))
                                            .frame(width: 70, height: 70)
                                    )
                            }
                        }
                        
                        //                            Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                }
                
                // Bottom button
                VStack {
                    Button("ترشيح") {
                        // Nomination action
                        isButton()
                    }
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color(red: 0.7, green: 0.3, blue: 0.6))
                    .cornerRadius(12)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                }
                .background(Color.white)
            }
        }
    }
}


struct Candidate: Identifiable {
    let id: Int?
    let name: String?
    let description: String?
    let imageName: String?
}

struct VotingDetailsView_Previews: PreviewProvider {
    static var previews: some View {
        VotingDetailsView(navigationManager: NavigationManager())
    }
}
