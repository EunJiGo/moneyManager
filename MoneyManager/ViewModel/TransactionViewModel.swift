//
//  TransactionViewModel.swift
//  MoneyManager
//
//  Created by 고은지 on 4/16/26.
//
import Foundation
import SwiftUI

class TransactionViewModel: ObservableObject {
    @Published var transactions: [Transaction] = []
    var groupedTransactions: [String: [Transaction]] {
        Dictionary(grouping: transactions, by: { $0.date})
    }
    var sortedDates: [String] {
        groupedTransactions.keys.sorted(by: >)
    }
    
    func filteredTransactions(for currentDate: Date) -> [Transaction] {
        transactions.filter {
            guard let date = DateFormatter.yyyyMMdd.date(from: $0.date) else { return false }
            return Calendar.current.isDate(date, equalTo: currentDate, toGranularity: .month)
        }
    }

    func groupedTransactions(for currentDate: Date) -> [String: [Transaction]] {
        let filtered = filteredTransactions(for: currentDate)
        return Dictionary(grouping: filtered, by: { $0.date })
    }

    func sortedDates(for currentDate: Date) -> [String] {
        groupedTransactions(for: currentDate).keys.sorted(by: >)
    }
    
    
    init() {
        load()
    }
    
    func load() {
        let data = Data(dummyTransactions.utf8)
        
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        
        do {
            let result = try decoder.decode([Transaction].self, from: data)
            self.transactions = result
        } catch {
            print("TransactionViewModel Error: \(error)")
        }
    }
}
