import SwiftUI

struct HomeView2: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                // Top Banner with Greeting
                ZStack(alignment: .topTrailing) {
                    LinearGradient(
                        gradient: Gradient(colors: [Color.purple, Color.pink]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    .frame(height: 260)
                    .cornerRadius(20)
                    .overlay(
                        VStack(alignment: .trailing, spacing: 10) {
                            Text("مرحباً بك شادي")
                                .foregroundColor(.white)
                                .font(.title2)
                                .bold()
                                .padding(.top, 16)
                                .padding(.trailing, 16)

                            Spacer()
                            
                            // Carousel image placeholder
                            Image("banner") // Replace with your image
                                .resizable()
                                .scaledToFit()
                                .frame(height: 120)
                                .cornerRadius(12)
                                .padding(.horizontal)
                        }
                    )
                }

                // Section Title
                HStack {
                    Spacer()
                    Text("الخدمات")
                        .font(.title3)
                        .bold()
                        .padding(.trailing)
                }

                // Grid Items
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                    ServiceItem(title: "الأحداث", color: .pink, icon: "calendar")
                    ServiceItem(title: "التصويت", color: .blue.opacity(0.6), icon: "checkmark.seal")
                    ServiceItem(title: "الشبكة الطبية", color: .blue, icon: "stethoscope")
                    ServiceItem(title: "المزايا", color: .cyan, icon: "gift")
                    ServiceItem(title: "الشكوى", color: .pink.opacity(0.6), icon: "bubble.left.and.exclamationmark.bubble.right")
                    ServiceItem(title: "استبيان والاستطلاع", color: .green, icon: "doc.text")
                }
                .padding(.horizontal)
                .padding(.bottom, 40)
            }
        }
        .background(Color(.systemGroupedBackground))
    }
}

struct ServiceItem: View {
    var title: String
    var color: Color
    var icon: String

    var body: some View {
        VStack {
            Image(systemName: icon)
                .resizable()
                .scaledToFit()
                .frame(height: 30)
                .foregroundColor(.white)
            Text(title)
                .foregroundColor(.white)
                .font(.headline)
        }
        .frame(maxWidth: .infinity, minHeight: 100)
        .background(color)
        .cornerRadius(16)
    }
}
