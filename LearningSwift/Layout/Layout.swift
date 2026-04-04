//
//  Layour.swift
//  LearningSwift
//
//  Created by Faron Gottlieb on 2026/04/03.
//

import SwiftUI

struct Layout: View {
    var body: some View {
//        HorizontalLayout()
//        VerticalLayout()
//        ZLayout()
//        MyLayout()
        CleanLayout()
    }
}

struct HorizontalLayout: View {
    var body: some View {
        HStack(alignment: .bottom,spacing: 16) {
            Text("A")
                .frame(width:50,height: 50)
                .background(Color.red)
                .padding(10)
            Spacer()
            Text("B")
                .frame(width:50,height: 70)
                .background(Color.blue)
                .padding(10)
            Spacer()
            Text("C")
                .frame(width:40,height: 40)
                .background(Color.green)
                .padding(10)
        }
        .frame(maxWidth: .infinity)
        .background(Color.black)
        
        
    }
}

struct VerticalLayout: View {
    var body: some View {
        VStack(alignment: .leading,spacing: 16) {
            Text("A")
                .frame(width:50,height: 50)
                .background(Color.red)
                .padding(10)
            Text("B")
                .frame(width:50,height: 70)
                .background(Color.blue)
                .padding(10)
            Text("C")
                .frame(width:40,height: 40)
                .background(Color.green)
                .padding(10)
        }
        .frame(maxWidth: .infinity)
        .background(Color.black)
        
    }
}

struct ZLayout: View {
    var body: some View {
        
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.gray.opacity(0.2))
                .frame(width: 200, height: 120)
            
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.green.opacity(0.2))
                .frame(width: 100, height: 60)
            
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.blue.opacity(0.2))
                .frame(width: 50, height: 30)
        }
        .frame(width: 300, height: 200, alignment: .bottomLeading)
        .background(Color.red)
        
        
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.gray.opacity(0.2))
                .frame(width: 200, height: 120)
            
            Text("Background")
                .foregroundStyle(.secondary)
        }
        
        
        ZStack(alignment: .topTrailing) {
            Image(systemName: "photo.fill")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 150, height: 150)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            
            Text("New")
                .font(.caption2)
                .fontWeight(.bold)
                .foregroundStyle(.white)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.red)
                .clipShape(Capsule())
                .padding(8)
        }
 
        
        ZStack {
            Circle()
                .fill(Color.blue.gradient)
                .frame(width: 100, height: 100)
            
            Circle()
                .strokeBorder(Color.white, lineWidth: 4)
                .frame(width: 100, height: 100)
            
            Image(systemName: "star.fill")
                .font(.system(size: 40))
                .foregroundStyle(.white)
        }
      
    }
}

struct MyLayout:View {
    var body: some View {
        VStack{
            HStack{
                Button("Button1"){}
                    .padding(10)
                Spacer()
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.gray.opacity(0.2))
                        .frame(width: 200, height: 120)
                    
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.green.opacity(0.2))
                        .frame(width: 100, height: 60)
                    
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.blue.opacity(0.2))
                        .frame(width: 50, height: 30)
                }.padding(10)
                
            }
            HStack{
                Button("Button2"){}
                    .padding(10)
            }
            .frame(maxWidth: .infinity, alignment: .topLeading)
            .background(Color.green)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .background(Color.red)
    }
}

struct CleanLayout: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            
            HStack(alignment: .top) {
                VStack {
                    Button("Button1") {}
                        .padding()
                        .background(Color.green)
                        .cornerRadius(10)
                    Button("Button2") {}
                        .padding()
                        .background(Color.green)
                        .cornerRadius(10)
                    Button("Button3") {}
                        .padding()
                        .background(Color.green)
                        .cornerRadius(10)
                    Button("Button4") {}
                        .padding()
                        .background(Color.green)
                        .cornerRadius(10)
                    Button("Button5") {}
                        .padding()
                        .background(Color.green)
                        .cornerRadius(10)
                }
                
                Spacer()
                
                VStack {
                    ZStack() {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.gray.opacity(0.2))
                            .frame(width: 200, height: 120)
                        
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.green.opacity(0.2))
                            .frame(width: 100, height: 60)
                        
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.blue.opacity(0.2))
                            .frame(width: 50, height: 30)
                    }
                    Spacer()
                }
            }
            
           
            
            Spacer()
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(Color.red)
    }
}

#Preview {
    Layout()
}
