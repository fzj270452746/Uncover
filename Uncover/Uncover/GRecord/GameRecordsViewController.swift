//
//  GameRecordsViewController.swift
//  Uncover
//
//  Created by Zhao on 2025/11/13.
//

import UIKit

class GameRecordsViewController: UIViewController {
    
    let backButton = UIButton.createBackButton()
    let titleLabel = UILabel()
    let modeSegmentedControl = UISegmentedControl(items: ["Classic", "Progressive"])
    let tableView = UITableView()
    let emptyLabel = UILabel()
    let clearAllButton = UIButton.createStyledButton(title: "Clear All Records", fontSize: 16)
    
    var classicRecords: [GameRecord] = []
    var progressiveRecords: [ProgressiveGameRecord] = []
    var currentMode: Int = 0
    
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
        
        titleLabel.text = "Game Records"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 32)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center
        titleLabel.layer.shadowColor = UIColor.black.cgColor
        titleLabel.layer.shadowOffset = CGSize(width: 2, height: 2)
        titleLabel.layer.shadowOpacity = 0.8
        titleLabel.layer.shadowRadius = 3
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(titleLabel)
        
        modeSegmentedControl.selectedSegmentIndex = 0
        modeSegmentedControl.backgroundColor = UIColor(white: 1.0, alpha: 0.2)
        modeSegmentedControl.selectedSegmentTintColor = UIColor(red: 0.8, green: 0.6, blue: 0.4, alpha: 1.0)
        modeSegmentedControl.setTitleTextAttributes([.foregroundColor: UIColor.white], for: .normal)
        modeSegmentedControl.setTitleTextAttributes([.foregroundColor: UIColor.black], for: .selected)
        modeSegmentedControl.addTarget(self, action: #selector(modeChanged), for: .valueChanged)
        modeSegmentedControl.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(modeSegmentedControl)
        
        tableView.delegate = self
        tableView.dataSource = self
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.register(RecordCell.self, forCellReuseIdentifier: "RecordCell")
        tableView.register(ProgressiveRecordCell.self, forCellReuseIdentifier: "ProgressiveRecordCell")
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        
        emptyLabel.text = "No game records yet.\nPlay a game to see your records here!"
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
            
            modeSegmentedControl.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 15),
            modeSegmentedControl.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            modeSegmentedControl.widthAnchor.constraint(equalToConstant: 280),
            modeSegmentedControl.heightAnchor.constraint(equalToConstant: 35),
            
            tableView.topAnchor.constraint(equalTo: modeSegmentedControl.bottomAnchor, constant: 15),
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
        classicRecords = GameRecordManager.shared.getAllRecords()
        progressiveRecords = GameRecordManager.shared.getAllProgressiveRecords()
        updateUI()
    }
    
    func updateUI() {
        let isEmpty = currentMode == 0 ? classicRecords.isEmpty : progressiveRecords.isEmpty
        emptyLabel.isHidden = !isEmpty
        tableView.isHidden = isEmpty
        clearAllButton.isHidden = isEmpty
        
        if currentMode == 0 {
            emptyLabel.text = "No game records yet.\nPlay a game to see your records here!"
        } else {
            emptyLabel.text = "No progressive records yet.\nTry Progressive Mode to see your records here!"
        }
        
        tableView.reloadData()
    }
    
    @objc func modeChanged() {
        currentMode = modeSegmentedControl.selectedSegmentIndex
        updateUI()
    }
    
    @objc func backButtonTapped() {
        dismiss(animated: true)
    }
    
    @objc func clearAllButtonTapped() {
        let modeText = currentMode == 0 ? "classic" : "progressive"
        let alert = UIAlertController(
            title: "Clear All Records",
            message: "Are you sure you want to delete all \(modeText) records? This action cannot be undone.",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Clear All", style: .destructive) { [weak self] _ in
            guard let self = self else { return }
            if self.currentMode == 0 {
                GameRecordManager.shared.deleteAllRecords()
            } else {
                GameRecordManager.shared.deleteAllProgressiveRecords()
            }
            self.loadRecords()
        })
        
        present(alert, animated: true)
    }
}

