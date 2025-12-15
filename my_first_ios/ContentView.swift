//
//  ContentView.swift
//  my_first_ios
//
//  Created by Pragati Tripathi on 14/12/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var count = 0
    
    var body: some View {
        ZStack {
            // Background
            Color(red: 0.27, green: 0.60, blue: 0.64)
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                
                // Title
                Text("counter app")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.purple)
                    .padding()
                    .background(Color.yellow)
                    .cornerRadius(8)
                
//                Spacer()
                
                // Counter value
                Text("\(count)")
                    .font(.system(size: 80, weight: .bold))
                    .foregroundColor(.black)
                
                // Count button (circle)
                Button(action: {
                    count += 1
                }) {
                    Text("count")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(width: 180, height: 180)
                        .background(Color.purple)
                        .clipShape(Circle())
                }
                
                // Reset button
                Button(action: {
                    count = 0
                }) {
                    Text("reset")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 40)
                        .padding(.vertical, 12)
                        .background(Color.purple)
                        .cornerRadius(8)
                }
                
//                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
