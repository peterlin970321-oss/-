//
//  ContentView.swift
//  用形狀創作圖案
//
//  Created by 林佳諒 on 2026/3/23.
//

import SwiftUI
import SwiftData

// 葉子
struct RowletLeafShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let centerX = rect.midX
        let centerY = rect.midY
        
        // 左側葉子
        path.move(to: CGPoint(x: centerX, y: centerY))
        path.addQuadCurve(to: CGPoint(x: rect.minX, y: centerY),
                          control: CGPoint(x: centerX - rect.width * 0.25, y: rect.minY))
        path.addQuadCurve(to: CGPoint(x: centerX, y: centerY),
                          control: CGPoint(x: centerX - rect.width * 0.25, y: rect.maxY))

        // 右側葉子
        path.move(to: CGPoint(x: centerX, y: centerY))
        path.addQuadCurve(to: CGPoint(x: rect.maxX, y: centerY),
                          control: CGPoint(x: centerX + rect.width * 0.25, y: rect.minY))
        path.addQuadCurve(to: CGPoint(x: centerX, y: centerY),
                          control: CGPoint(x: centerX + rect.width * 0.25, y: rect.maxY))
        
        return path
    }
}

struct RowletView: View {
    // 顏色
    let tealBgColor = Color(red: 0.30, green: 0.71, blue: 0.53)
    let bodyBeigeColor = Color(red: 0.96, green: 0.88, blue: 0.78)
    let leafGreenColor = Color(red: 0.0, green: 0.68, blue: 0.54)
    let beakGreyColor = Color(red: 0.91, green: 0.91, blue: 0.91)
    let beakOrangeColor = Color(red: 0.94, green: 0.55, blue: 0.40)
    let feetOrangeColor = Color(red: 1.00 , green: 0.55, blue: 0.40)

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                tealBgColor.ignoresSafeArea()
                
                // 身體
                Circle()
                    .fill(bodyBeigeColor)
                    .frame(width: 200, height: 200)
                    .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
                
                // 眼睛
                Group {
                    // 左眼
                    ZStack {
                        Circle().fill(.white).frame(width: 85, height: 85)
                        Ellipse().fill(.black).frame(width: 25, height: 40)
                        Ellipse().fill(.white).frame(width: 8, height: 13)
                    }
                    .position(x: geometry.size.width / 2 - 35, y: geometry.size.height / 2 - 30)
                    
                    // 右眼
                    ZStack {
                        Circle().fill(.white).frame(width: 85, height: 85)
                        Ellipse().fill(.black).frame(width: 25, height: 40)
                        Ellipse().fill(.white).frame(width: 8, height: 13)
                    }
                    .position(x: geometry.size.width / 2 + 35, y: geometry.size.height / 2 - 30)
                }
                
                // 嘴巴
                Group {
                    Ellipse()
                        .fill(beakGreyColor)
                        .frame(width: 30, height: 45)
                        .position(x: geometry.size.width / 2, y: geometry.size.height / 2 - 30)
                    Ellipse()
                        .fill(beakOrangeColor)
                        .frame(width: 20, height: 15)
                        .position(x: geometry.size.width / 2, y: geometry.size.height / 2 - 17)
                }
                
               
                // 肚子
                ZStack {
                    Group {
                        Ellipse()
                            .fill(.white)
                            .frame(width: 120, height: 80)
                            .position(x: 100, y: 160)
                    }
                    .mask(Circle())
                }
                .frame(width: 200, height: 200)
                .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
                
                // 6. 腳
                Group {
                    // 左腳
                    Ellipse()
                        .fill(feetOrangeColor)
                        .frame(width: 30, height: 15)
                        .position(x: geometry.size.width / 2 - 30, y: geometry.size.height / 2 + 100)
                    
                    // 右腳
                    Ellipse()
                        .fill(feetOrangeColor)
                        .frame(width: 30, height: 15)
                        .position(x: geometry.size.width / 2 + 30, y: geometry.size.height / 2 + 100)
                    
                // 葉子位置
                RowletLeafShape()
                    .fill(leafGreenColor)
                    .frame(width: 130, height: 60)
                    .position(x: geometry.size.width / 2, y: geometry.size.height / 2 + 20)
                    
                Text("木木梟 Rowlet")
                    .font(.system(size: 30, weight:.bold, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.top, 320)
                    
                }
            }
        }
    }
}

struct ContentView: View {
    var body: some View {
        RowletView()
    }
}

#Preview {
    ContentView()
}
