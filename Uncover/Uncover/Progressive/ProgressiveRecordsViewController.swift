//
//  ProgressiveRecordsViewController.swift
//  Uncover
//
//  Created by Zhao on 2025/11/13.
//

import UIKit

class ProgressiveRecordsViewController: UIViewController {
    
    let backButton = UIButton.createBackButton()
    let titleLabel = UILabel()
    let tableView = UITableView()
    let emptyLabel = UILabel()
    let clearAllButton = UIButton.createStyledButton(title: "Clear All Records", fontSize: 16)
    
    var records: [ProgressiveGameRecord] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        setupActions()
        loadRecords()
    }
    
    func setupUI() {
        view.addBackgroundImage(named: "mahBackgroundImage", alpha: 0.3)
        
        backButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backButton)
        
        titleLabel.text = "Progressive Records"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 30)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center
        titleLabel.layer.shadowColor = UIColor.black.cgColor
        titleLabel.layer.shadowOffset = CGSize(width: 2, height: 2)
        titleLabel.layer.shadowOpacity = 0.8
        titleLabel.layer.shadowRadius = 3
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(titleLabel)
        
        tableView.delegate = self
        tableView.dataSource = self
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.register(ProgressiveRecordCell.self, forCellReuseIdentifier: "ProgressiveRecordCell")
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        
        emptyLabel.text = "No progressive records yet.\nTry Progressive Mode to see your records here!"
        emptyLabel.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        emptyLabel.textColor = UIColor(red: 1.0, green: 0.9, blue: 0.7, alpha: 1.0)
        emptyLabel.textAlignment = .center
        emptyLabel.numberOfLines = 0
        emptyLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(emptyLabel)
        
        clearAllButton.translatesAutoresizingMaskIntoConstraints = false
        clearAllButton.addPressAnimation()
        view.addSubview(clearAllButton)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            backButton.widthAnchor.constraint(equalToConstant: 50),
            backButton.heightAnchor.constraint(equalToConstant: 50),
            
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 15),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            tableView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            tableView.bottomAnchor.constraint(equalTo: clearAllButton.topAnchor, constant: -20),
            
            emptyLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            emptyLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            emptyLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            
            clearAllButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            clearAllButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            clearAllButton.widthAnchor.constraint(equalToConstant: 220),
            clearAllButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    func setupActions() {
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        clearAllButton.addTarget(self, action: #selector(clearAllButtonTapped), for: .touchUpInside)
    }
    
    func loadRecords() {
        records = GameRecordManager.shared.getAllProgressiveRecords()
        updateUI()
    }
    
    func updateUI() {
        let isEmpty = records.isEmpty
        emptyLabel.isHidden = !isEmpty
        tableView.isHidden = isEmpty
        clearAllButton.isHidden = isEmpty
        tableView.reloadData()
    }
    
    @objc func backButtonTapped() {
        dismiss(animated: true)
    }
    
    @objc func clearAllButtonTapped() {
        let alert = UIAlertController(
            title: "Clear All Records",
            message: "Are you sure you want to delete all progressive records? This action cannot be undone.",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Clear All", style: .destructive) { [weak self] _ in
            GameRecordManager.shared.deleteAllProgressiveRecords()
            self?.loadRecords()
        })
        
        present(alert, animated: true)
    }
}

extension ProgressiveRecordsViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return records.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ProgressiveRecordCell", for: indexPath) as! ProgressiveRecordCell
        let record = records[indexPath.row]
        cell.configure(with: record, rank: indexPath.row + 1)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 110
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            GameRecordManager.shared.deleteProgressiveRecord(at: indexPath.row)
            loadRecords()
        }
    }
    
    func tableView(_ tableView: UITableView, titleForDeleteConfirmationButtonForRowAt indexPath: IndexPath) -> String? {
        return "Delete"
    }
}

class ProgressiveRecordCell: UITableViewCell {
    
    let containerView = UIView()
    let rankLabel = UILabel()
    let roundLabel = UILabel()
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
        
        containerView.backgroundColor = UIColor(red: 0.7, green: 0.4, blue: 0.2, alpha: 0.75)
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
        
        roundLabel.font = UIFont.boldSystemFont(ofSize: 26)
        roundLabel.textColor = .white
        roundLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(roundLabel)
        
        scoreLabel.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        scoreLabel.textColor = UIColor(red: 1.0, green: 0.95, blue: 0.8, alpha: 1.0)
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
            
            roundLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 12),
            roundLabel.leadingAnchor.constraint(equalTo: rankLabel.trailingAnchor, constant: 15),
            roundLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -15),
            
            scoreLabel.topAnchor.constraint(equalTo: roundLabel.bottomAnchor, constant: 4),
            scoreLabel.leadingAnchor.constraint(equalTo: roundLabel.leadingAnchor),
            scoreLabel.trailingAnchor.constraint(equalTo: roundLabel.trailingAnchor),
            
            detailsLabel.topAnchor.constraint(equalTo: scoreLabel.bottomAnchor, constant: 5),
            detailsLabel.leadingAnchor.constraint(equalTo: roundLabel.leadingAnchor),
            detailsLabel.trailingAnchor.constraint(equalTo: roundLabel.trailingAnchor),
            
            dateLabel.topAnchor.constraint(equalTo: detailsLabel.bottomAnchor, constant: 5),
            dateLabel.leadingAnchor.constraint(equalTo: roundLabel.leadingAnchor),
            dateLabel.trailingAnchor.constraint(equalTo: roundLabel.trailingAnchor),
            dateLabel.bottomAnchor.constraint(lessThanOrEqualTo: containerView.bottomAnchor, constant: -10)
        ])
    }
    
    func configure(with record: ProgressiveGameRecord, rank: Int) {
        rankLabel.text = "#\(rank)"
        roundLabel.text = "Round \(record.round)"
        scoreLabel.text = "Score: \(record.score)"
        detailsLabel.text = "Steps: \(record.steps) • Time: \(record.formattedTime)"
        dateLabel.text = record.formattedDate
        
        if rank == 1 {
            rankLabel.text = "🏆"
        } else if rank == 2 {
            rankLabel.text = "🥈"
        } else if rank == 3 {
            rankLabel.text = "🥉"
        }
    }
}

