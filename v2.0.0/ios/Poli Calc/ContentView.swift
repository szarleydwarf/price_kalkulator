import SwiftUI
import Playgrounds

struct ContentView: View {
    @State private var path: NavigationPath = NavigationPath()
    
    var body: some View {
        NavStack(path: $path){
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
}

#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
