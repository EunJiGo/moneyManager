//
//  Transaction.swift
//  MoneyManager
//
//  Created by 고은지 on 4/16/26.
//

import Foundation

struct Transaction: Codable, Identifiable {
    let id = UUID()
    
    let date: String         // 使用日
    let category: String
    let title: String
    let description: String
    let payment: String
    let amount: Int
    let isIncome: Bool
    let createdAt: Date      // 登録日
}

