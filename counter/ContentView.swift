import SwiftUI

struct blueButton: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .background(Color.blue)
            .foregroundStyle(.white)
            .clipShape(Capsule())
    }
}

struct RedButtton: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .background(Color.red)
            .foregroundStyle(.white)
            .clipShape(Capsule())
    }
}



//struct ContentView: View {
//    @State private var count:Int = 0
//    var body: some View {
//        VStack {
//            Button("Increment"){
//                count+=1;
//            }
//            .buttonStyle(blueButton())
//            Button("Decrement"){
//                count-=1
//            }
//            .buttonStyle(blueButton())
//            Text("Focus Session : \(count)")
//                .foregroundStyle(.red)
//            
////            Text("\(currentDate)")
//
//        }
//        .padding()
//        
//
//    }
//}


struct ContentView: View {
    @State private var count:Int = 1500
    @State private var isActive = false
    @State private var timer: Timer?
    
    var formattedTime: String {
        let minutes = count / 60
        let seconds = count % 60
        
        return String(format: "%02d : %02d",minutes, seconds )
        
    }

    var body: some View {
        VStack{
            Text("Timer Remaining:  \(formattedTime)")
            
            Button("Start Timer"){
                startTimer()
            }
            .buttonStyle(RedButtton())
        }
    }
    
    func startTimer(){
        isActive = true
        timer =  Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            if count > 0 {
                count -= 1
            }
        }
        
    }
    
    func pauseTimer(){
        isActive = false
        timer?.invalidate()
    }
    
    func resetTImer(){
        isActive = false
        count = 1500
        timer?.invalidate()
    }

}



#Preview {
    ContentView()
}

