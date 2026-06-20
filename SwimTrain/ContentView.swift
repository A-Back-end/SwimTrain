//
//  ContentView.swift
//  SwimTrain
//
//  Created by А on 17/06/2026.
//

import SwiftUI

struct ContentView1: View {
    var body: some View {
        
        GeometryReader{ geo in
            ZStack{
                Image("Background")
                    .resizable()
                    .scaledToFill()
                    .edgesIgnoringSafeArea(.all)
                    .frame(width: geo.size.width, height: geo.size.width, alignment: .center)
            }
            .offset(x: 0, y: 90)
            
            VStack{
                Text("The World Is just One")
                Text("Flight away")
                
            }
            .font(.largeTitle)
            .bold()
            .padding(.bottom, 200)
            .padding(.top, 450)
            .padding(.horizontal, 30)
            .foregroundColor(.white)
                
            VStack{
                Text("Find flights. Book Fast. Fly Easy")
            }
            .padding(.bottom, 200)
            .padding(.top, 550)
            .padding(.horizontal, 80)
            .foregroundColor(.white)
            
            
            VStack(spacing: 12) {
                
                Button(action: {
                    // действие при нажатии
                }) {
                    Text("Book Flight")
                        .foregroundColor(.white)
                        .frame(width: 350, alignment: .center)
                        .padding(.vertical, 16)
                        .background(Color(red: 0.08, green: 0.16, blue: 0.27))
                        .cornerRadius(12)
                }
                
                Button(action: {
                    // действие при нажатии
                }) {
                    Text("Continue")
                        .font(.system(size: 17))
                        .foregroundColor(.gray)
                        .frame(width: 350, alignment: .center)
                        .padding(.vertical, 16)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .border(Color.gray, width: 2)
                        .background(Color.white)
                        .cornerRadius(12)
                }
                
                
            }
            .frame(maxWidth: .infinity, alignment: .center)
            .padding(38)
            .background(Color(red: 0.04, green: 0.08, blue: 0.13))
            .italic()
            .padding(.bottom, 200)
            .padding(.top, 600)
      
           
        }
        
    }
}

#Preview {
    ContentView1()
}
