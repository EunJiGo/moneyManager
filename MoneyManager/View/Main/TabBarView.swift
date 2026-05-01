//
//  TabBarView.swift
//  MoneyManager
//
//  Created by 고은지 on 4/17/26.
//
import SwiftUI

struct TabBarView: View {
    @Binding var selectedTab: String
    let tabs: [String]
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(tabs, id: \.self) { tab in
                VStack(spacing: 6) {
                    Text(tab)
                        .font(.subheadline)
                        .foregroundStyle(selectedTab == tab ? .black : .gray)
                    Rectangle()
                        .frame(height: selectedTab == tab ? 2 : 1)
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(selectedTab == tab ? .red : Color(.systemGray6)) // .clear
                }
                
                .onTapGesture{
                    selectedTab = tab
                }
            }
        }
    }
}
