//
//  GameRecordsViewController+Extension.swift
//  Uncover
//
//  Created by Zhao on 2025/11/13.
//

import UIKit

extension GameRecordsViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return currentMode == 0 ? classicRecords.count : progressiveRecords.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if currentMode == 0 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "RecordCell", for: indexPath) as! RecordCell
            let record = classicRecords[indexPath.row]
            cell.configure(with: record, index: indexPath.row + 1)
            return cell
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: "ProgressiveRecordCell", for: indexPath) as! ProgressiveRecordCell
            let record = progressiveRecords[indexPath.row]
            cell.configure(with: record, rank: indexPath.row + 1)
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return currentMode == 0 ? 100 : 110
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            if currentMode == 0 {
                GameRecordManager.shared.deleteRecord(at: indexPath.row)
            } else {
                GameRecordManager.shared.deleteProgressiveRecord(at: indexPath.row)
            }
            loadRecords()
        }
    }
    
    func tableView(_ tableView: UITableView, titleForDeleteConfirmationButtonForRowAt indexPath: IndexPath) -> String? {
        return "Delete"
    }
}

class RecordCell: UITableViewCell {
    
    let containerView = UIView()
    let rankLabel = UILabel()
    let scoreLabel = UILabel()
    let detailsLabel = UILabel()
    let dateLabel = UILabel()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupUI() {
        backgroundColor = .clear
        selectionStyle = .none
        
        containerView.backgroundColor = UIColor(red: 0.6, green: 0.3, blue: 0.2, alpha: 0.75)
        containerView.layer.cornerRadius = 12
        containerView.layer.borderWidth = 2
        containerView.layer.borderColor = UIColor(red: 0.8, green: 0.6, blue: 0.4, alpha: 1.0).cgColor
        containerView.layer.shadowColor = UIColor.black.cgColor
        containerView.layer.shadowOffset = CGSize(width: 0, height: 2)
        containerView.layer.shadowOpacity = 0.3
        containerView.layer.shadowRadius = 4
        containerView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(containerView)
        
        rankLabel.font = UIFont.boldSystemFont(ofSize: 24)
        rankLabel.textColor = UIColor(red: 1.0, green: 0.85, blue: 0.5, alpha: 1.0)
        rankLabel.textAlignment = .center
        rankLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(rankLabel)
        
        scoreLabel.font = UIFont.boldSystemFont(ofSize: 22)
        scoreLabel.textColor = .white
        scoreLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(scoreLabel)
        
        detailsLabel.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        detailsLabel.textColor = UIColor(red: 1.0, green: 0.9, blue: 0.8, alpha: 1.0)
        detailsLabel.numberOfLines = 0
        detailsLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(detailsLabel)
        
        dateLabel.font = UIFont.systemFont(ofSize: 13, weight: .regular)
        dateLabel.textColor = UIColor(red: 0.9, green: 0.8, blue: 0.7, alpha: 1.0)
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(dateLabel)
        
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 5),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -5),
            
            rankLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 15),
            rankLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            rankLabel.widthAnchor.constraint(equalToConstant: 40),
            
            scoreLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 12),
            scoreLabel.leadingAnchor.constraint(equalTo: rankLabel.trailingAnchor, constant: 15),
            scoreLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -15),
            
            detailsLabel.topAnchor.constraint(equalTo: scoreLabel.bottomAnchor, constant: 5),
            detailsLabel.leadingAnchor.constraint(equalTo: scoreLabel.leadingAnchor),
            detailsLabel.trailingAnchor.constraint(equalTo: scoreLabel.trailingAnchor),
            
            dateLabel.topAnchor.constraint(equalTo: detailsLabel.bottomAnchor, constant: 5),
            dateLabel.leadingAnchor.constraint(equalTo: scoreLabel.leadingAnchor),
            dateLabel.trailingAnchor.constraint(equalTo: scoreLabel.trailingAnchor),
            dateLabel.bottomAnchor.constraint(lessThanOrEqualTo: containerView.bottomAnchor, constant: -10)
        ])
    }
    
    func configure(with record: GameRecord, index: Int) {
        rankLabel.text = "\(index)"
        scoreLabel.text = "Score: \(record.score)"
        detailsLabel.text = "Steps: \(record.steps) • Time: \(record.formattedTime)"
        dateLabel.text = record.formattedDate
        
        if index == 1 {
            rankLabel.text = "🏆"
        } else if index == 2 {
            rankLabel.text = "🥈"
        } else if index == 3 {
            rankLabel.text = "🥉"
        }
    }
}

