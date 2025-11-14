//
//  ProgressiveGameRecord.swift
//  Uncover
//
//  Created by Zhao on 2025/11/13.
//

import Foundation

struct ProgressiveGameRecord: Codable {
    let id: UUID
    let round: Int
    let steps: Int
    let timeInSeconds: Int
    let date: Date
    let score: Int
    
    init(round: Int, steps: Int, timeInSeconds: Int, score: Int) {
        self.id = UUID()
        self.round = round
        self.steps = steps
        self.timeInSeconds = timeInSeconds
        self.date = Date()
        self.score = score
    }
    
    var formattedTime: String {
        let minutes = timeInSeconds / 60
        let seconds = timeInSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM dd, yyyy HH:mm"
        return formatter.string(from: date)
    }
}

