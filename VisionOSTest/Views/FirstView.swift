import SwiftUI

struct FirstView: View {
    @State private var isBtnClicked = false
    
    var body: some View {
        if isBtnClicked {
            NavigationView {
                HomeView()
            }
            .navigationViewStyle(.stack)
        } else {
            ZStack {
                Image("beijing")
                    .resizable()
                    .cornerRadius(40)
                VStack {
                    Spacer()
                    HStack {
                        Button {
                            self.isBtnClicked = true
                        } label: {
                            Image("jinru")
                        }
                        .buttonStyle(.plain)
                        .padding(.bottom, 45)
                        .padding(.leading, 15)
                        Spacer()
                    }
                }
            }
        }
    }
}

#Preview(windowStyle: .automatic) {
    FirstView()
}
