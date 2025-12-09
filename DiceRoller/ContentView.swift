//
//  ContentView.swift
//  DiceRoller
//
//  Created by USER922-21 on 15/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State private var numberDot = 1
    @State private var numberDot2 = 1
    @State private var numberDot3 = 1
  
    
    var body: some View {
        Text("ทอยเต๋า")
            .font(.system(size: 40))
            .padding()
        HStack{
            VStack{
                Image(systemName: "die.face.\(numberDot)")
                    .font(.system(size: 100))
                
                Button(action:{
                    
                    withAnimation{
                        numberDot = Int.random(in: 1...6)
                    }
                    
                },label:{
                    Text("Roll")
                })
                .buttonStyle(.bordered)
            }
            
            VStack{
                Image(systemName: "die.face.\(numberDot2)")
                    .font(.system(size: 100))
                
                Button(action:{
                    
                    withAnimation{
                        numberDot2 = Int.random(in: 1...6)
                    }
                    
                },label:{
                    Text("Roll")
                })
                .buttonStyle(.bordered)
            }
            
            VStack{
                Image(systemName: "die.face.\(numberDot3)")
                    .font(.system(size: 100))
                
                Button(action:{
                    
                    withAnimation{
                        numberDot3 = Int.random(in: 1...6)
                    }
                    
                },label:{
                    Text("Roll")
                })
                .buttonStyle(.bordered)
            }
        }
        
        Text("\(numberDot + numberDot2 + numberDot3)")
            .font(.system(size: 70))
        
        Button(action:{
            
            numberDot = 1
            numberDot2 = 1
            numberDot3 = 1
        },label:{
            Text("Reset")
                .underline()
                
        })
    }
}

#Preview {
    ContentView()
}
