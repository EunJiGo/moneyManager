//
//  MoneyManagerApp.swift
//  MoneyManager
//
//  Created by 고은지 on 4/16/26.
//

import SwiftUI

@main
struct MoneyManagerApp: App {
    
    init() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground() // 불투명 배경 설정
        appearance.backgroundColor = UIColor.white // 배경색 흰색

        // 文字サイズ設定
        appearance.stackedLayoutAppearance.normal.titleTextAttributes = [
                    .font: UIFont.systemFont(ofSize: 15)
                ]
        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [
                  .font: UIFont.systemFont(ofSize: 15, weight: .semibold)
              ]
        
        // パブバー色設定
        appearance.stackedLayoutAppearance.selected.iconColor = UIColor.blue
//        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor.blue]

        // 適用
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }

    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
