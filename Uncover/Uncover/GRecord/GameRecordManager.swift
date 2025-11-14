//
//  GameRecordManager.swift
//  Uncover
//
//  Created by Zhao on 2025/11/13.
//

import Foundation

class GameRecordManager {
    static let shared = GameRecordManager()
    
    let recordsKey = "gameRecords"
    let progressiveRecordsKey = "progressiveGameRecords"
    let maxRecords = 100
    
    func saveRecord(_ record: GameRecord) {
        var records = getAllRecords()
        records.insert(record, at: 0)
        
        if records.count > maxRecords {
            records = Array(records.prefix(maxRecords))
        }
        
        if let encoded = try? JSONEncoder().encode(records) {
            UserDefaults.standard.set(encoded, forKey: recordsKey)
        }
    }
    
    func getAllRecords() -> [GameRecord] {
        guard let data = UserDefaults.standard.data(forKey: recordsKey),
              let records = try? JSONDecoder().decode([GameRecord].self, from: data) else {
            return []
        }
        return records
    }
    
    func deleteRecord(at index: Int) {
        var records = getAllRecords()
        guard index < records.count else { return }
        records.remove(at: index)
        
        if let encoded = try? JSONEncoder().encode(records) {
            UserDefaults.standard.set(encoded, forKey: recordsKey)
        }
    }
    
    func deleteAllRecords() {
        UserDefaults.standard.removeObject(forKey: recordsKey)
    }
    
    func getBestScore() -> Int? {
        let records = getAllRecords()
        return records.map { $0.score }.max()
    }
    
    // Progressive Mode Methods
    func saveProgressiveRecord(_ record: GameRecord, round: Int) {
        let progressiveRecord = ProgressiveGameRecord(
            round: round,
            steps: record.steps,
            timeInSeconds: record.timeInSeconds,
            score: record.score
        )
        
        var records = getAllProgressiveRecords()
        records.insert(progressiveRecord, at: 0)
        
        if records.count > maxRecords {
            records = Array(records.prefix(maxRecords))
        }
        
        if let encoded = try? JSONEncoder().encode(records) {
            UserDefaults.standard.set(encoded, forKey: progressiveRecordsKey)
        }
    }
    
    func getAllProgressiveRecords() -> [ProgressiveGameRecord] {
        guard let data = UserDefaults.standard.data(forKey: progressiveRecordsKey),
              let records = try? JSONDecoder().decode([ProgressiveGameRecord].self, from: data) else {
            return []
        }
        return records
    }
    
    func deleteProgressiveRecord(at index: Int) {
        var records = getAllProgressiveRecords()
        guard index < records.count else { return }
        records.remove(at: index)
        
        if let encoded = try? JSONEncoder().encode(records) {
            UserDefaults.standard.set(encoded, forKey: progressiveRecordsKey)
        }
    }
    
    func deleteAllProgressiveRecords() {
        UserDefaults.standard.removeObject(forKey: progressiveRecordsKey)
    }
    
    func getBestProgressiveRound() -> Int? {
        let records = getAllProgressiveRecords()
        return records.map { $0.round }.max()
    }
    
    func getBestProgressiveScore() -> Int? {
        let records = getAllProgressiveRecords()
        return records.map { $0.score }.max()
    }
}

