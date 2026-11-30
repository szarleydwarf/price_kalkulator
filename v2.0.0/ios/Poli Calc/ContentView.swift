import SwiftUI
import Playgrounds

struct ContentView: View {
    
    var body: some View {
        VStack {
            VStack {
                Text("Calculator Cen")
                    .font(.title)
            }
            .background(.red)
            .frame(width: .infinity)

            Spacer()
        }
    }
}

#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
