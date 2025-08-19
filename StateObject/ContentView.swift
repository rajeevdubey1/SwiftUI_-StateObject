//
//  ContentView.swift
//  StateObject
//
//  Created by Rajeev Dubey on 19/08/25.
//

import SwiftUI

final class CounterViewModel: ObservableObject{
    
    @Published var count = 0
    
    init() {
        print("Init called")
    }
    
    func increment(){
        count += 1
    }
}

struct ContentView: View {
    
    // Use @ObservedObject and check the differences between @StateObject Vs @ObservedObject
    @StateObject var vm = CounterViewModel()
    
    var body: some View {
        VStack (spacing: 16){
            Text("Counter is \(vm.count)")
            
            Button("Increment"){
                vm.increment()
            }.buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        RandonNumberView()
    }
}

struct RandonNumberView : View{
    
    @State var number : Int = 0
    var body: some View {
        VStack (spacing: 16){
            Text("Random Number is \(number)").font(.title)
            
            Button("Generate Random number"){
                number = (1...1000).randomElement() ?? 0
            }.buttonStyle(.borderedProminent)
            
            ContentView()
        }
        .padding()
    }
}
