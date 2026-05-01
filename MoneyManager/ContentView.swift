//
//  ContentView.swift
//  MoneyManager
//
//  Created by 고은지 on 4/16/26.
//

import SwiftUI

struct ContentView: View {
    // @State = 이 값이 바뀌면 화면을 다시 그려라
    @State private var currentDate: Date = Date()
    
    @StateObject var vm = TransactionViewModel()
    
    @State private var selectedTab = "一日"
    let tabs = ["一日", "日別", "月別", "カレンダー", "要約"]
    
    var body: some View {
        TabView{
            NavigationStack{
                VStack(spacing: 0) 	 {
                    HeaderView()
                    DateNavigationView(currentDate: $currentDate)
                    TabBarView(selectedTab: $selectedTab, tabs: tabs)
                    SummaryView(currentDate: $currentDate, vm: vm)
                    Rectangle()
                        .frame(height: 2)
                        .frame(maxWidth: .infinity)
                        .foregroundColor(Color(.systemGray4))
                    MoneyView(vm: vm, selectedTab: selectedTab, currentDate: currentDate)
                }
            }
            .tabItem { Label("home", systemImage: "house") }
            
            NavigationStack{
                VStack {
                    Text("2")
                }
            }
            .tabItem { Label("test", systemImage: "pencil") }
            NavigationStack{
                VStack {
                    Text("3")
                }
            }
            .tabItem { Label("myPage", systemImage: "person") }
        }
    }
}

#Preview {
    ContentView()
}
