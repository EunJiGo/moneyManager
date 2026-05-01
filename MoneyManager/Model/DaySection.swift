//
//  DaySection.swift
//  MoneyManager
//
//  Created by 고은지 on 4/16/26.
//

import Foundation

struct DaySection: Codable, Identifiable {
    let id = UUID()
    
    let date: String
    let items: [Transaction]      // 該当日の使用データ
}
