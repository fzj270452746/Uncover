//
//  ProgressiveGameViewController.swift
//  Uncover
//
//  Created by Zhao on 2025/11/13.
//

import UIKit

class ProgressiveGameViewController: UIViewController {
    
    let backButton = UIButton.createBackButton()
    let modeLabel = UILabel()
    let roundLabel = UILabel()
    let difficultyLabel = UILabel()
    let scoreLabel = UILabel()
    let stepsLabel = UILabel()
    let timeLabel = UILabel()
    
    let targetTileContainer = UIView()
    let targetTileImageView = UIImageView()
    let maskView = UIView()
    let holeShapeLayer = CAShapeLayer()
    
    let revealButton = UIButton.createStyledButton(title: "Reveal More", fontSize: 18)
    let hintLabel = UILabel()
    
    let optionsStackView = UIStackView()
    let optionsScrollView = UIScrollView()
    
    var allTiles: [MahTile] = []
    var currentTargetTile: MahTile?
    var optionTiles: [MahTile] = []
    
    var steps = 0
    var startTime: Date?
    var timer: Timer?
    var elapsedSeconds = 0
    var score = 1000
    
    // Progressive Mode specific
    var currentRound = 1
    var currentDifficulty = 1
    var holeRadius: CGFloat = 40  // 开始较大
    var initialHoleRadius: CGFloat = 40
    var radiusIncrement: CGFloat = 15
    var revealCount = 0
    var maxRevealCount = 15  // 开始时允许更多次数
    var numberOfOptions = 4  // 开始只有4个选项
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        setupActions()
        startNewRound()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        timer?.invalidate()
    }
    
    func setupUI() {
        view.addBackgroundImage(named: "mahBackgroundImage", alpha: 0.3)
        
        backButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backButton)
        
        modeLabel.text = "Progressive Mode"
        modeLabel.font = UIFont.boldSystemFont(ofSize: 20)
        modeLabel.textColor = UIColor(red: 1.0, green: 0.85, blue: 0.5, alpha: 1.0)
        modeLabel.textAlignment = .center
        modeLabel.layer.shadowColor = UIColor.black.cgColor
        modeLabel.layer.shadowOffset = CGSize(width: 1, height: 1)
        modeLabel.layer.shadowOpacity = 0.5
        modeLabel.layer.shadowRadius = 2
        modeLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(modeLabel)
        
        roundLabel.text = "Round: 1"
        roundLabel.font = UIFont.boldSystemFont(ofSize: 24)
        roundLabel.textColor = .white
        roundLabel.textAlignment = .center
        roundLabel.layer.shadowColor = UIColor.black.cgColor
        roundLabel.layer.shadowOffset = CGSize(width: 1, height: 1)
        roundLabel.layer.shadowOpacity = 0.5
        roundLabel.layer.shadowRadius = 2
        roundLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(roundLabel)
        
        difficultyLabel.text = "Difficulty: ⭐"
        difficultyLabel.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        difficultyLabel.textColor = UIColor(red: 1.0, green: 0.9, blue: 0.7, alpha: 1.0)
        difficultyLabel.textAlignment = .center
        difficultyLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(difficultyLabel)
        
        scoreLabel.text = "Score: \(score)"
        scoreLabel.font = UIFont.boldSystemFont(ofSize: 20)
        scoreLabel.textColor = .white
        scoreLabel.textAlignment = .center
        scoreLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scoreLabel)
        
        stepsLabel.text = "Steps: 0"
        stepsLabel.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        stepsLabel.textColor = .white
        stepsLabel.textAlignment = .center
        stepsLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stepsLabel)
        
        timeLabel.text = "Time: 00:00"
        timeLabel.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        timeLabel.textColor = .white
        timeLabel.textAlignment = .center
        timeLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(timeLabel)
        
        targetTileContainer.backgroundColor = UIColor(white: 1.0, alpha: 0.1)
        targetTileContainer.layer.cornerRadius = 15
        targetTileContainer.layer.borderWidth = 3
        targetTileContainer.layer.borderColor = UIColor(red: 0.8, green: 0.6, blue: 0.4, alpha: 1.0).cgColor
        targetTileContainer.layer.shadowColor = UIColor.black.cgColor
        targetTileContainer.layer.shadowOffset = CGSize(width: 0, height: 4)
        targetTileContainer.layer.shadowOpacity = 0.4
        targetTileContainer.layer.shadowRadius = 8
        targetTileContainer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(targetTileContainer)
        
        targetTileImageView.contentMode = .scaleAspectFit
        targetTileImageView.layer.cornerRadius = 12
        targetTileImageView.clipsToBounds = true
        targetTileImageView.translatesAutoresizingMaskIntoConstraints = false
        targetTileContainer.addSubview(targetTileImageView)
        
        maskView.backgroundColor = UIColor(red: 0.3, green: 0.2, blue: 0.15, alpha: 1.0)
        maskView.layer.cornerRadius = 12
        maskView.clipsToBounds = true
        maskView.translatesAutoresizingMaskIntoConstraints = false
        targetTileContainer.addSubview(maskView)
        
        revealButton.translatesAutoresizingMaskIntoConstraints = false
        revealButton.addPressAnimation()
        view.addSubview(revealButton)
        
        hintLabel.text = "Guess the tile!"
        hintLabel.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        hintLabel.textColor = UIColor(red: 1.0, green: 0.9, blue: 0.7, alpha: 1.0)
        hintLabel.textAlignment = .center
        hintLabel.numberOfLines = 0
        hintLabel.alpha = 0
        hintLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(hintLabel)
        
        optionsScrollView.showsHorizontalScrollIndicator = false
        optionsScrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(optionsScrollView)
        
        optionsStackView.axis = .horizontal
        optionsStackView.spacing = 15
        optionsStackView.distribution = .fillEqually
        optionsStackView.translatesAutoresizingMaskIntoConstraints = false
        optionsScrollView.addSubview(optionsStackView)
    }
    
    func setupConstraints() {
        let isIPad = UIDevice.current.userInterfaceIdiom == .pad
        let tileSize: CGFloat = isIPad ? 220 : 160
        let optionSize: CGFloat = isIPad ? 120 : 90
        
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            backButton.widthAnchor.constraint(equalToConstant: 50),
            backButton.heightAnchor.constraint(equalToConstant: 50),
            
            modeLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 15),
            modeLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            roundLabel.topAnchor.constraint(equalTo: modeLabel.bottomAnchor, constant: 8),
            roundLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            difficultyLabel.topAnchor.constraint(equalTo: roundLabel.bottomAnchor, constant: 5),
            difficultyLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            scoreLabel.topAnchor.constraint(equalTo: difficultyLabel.bottomAnchor, constant: 10),
            scoreLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            stepsLabel.topAnchor.constraint(equalTo: scoreLabel.bottomAnchor, constant: 5),
            stepsLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stepsLabel.trailingAnchor.constraint(equalTo: view.centerXAnchor, constant: -10),
            
            timeLabel.topAnchor.constraint(equalTo: scoreLabel.bottomAnchor, constant: 5),
            timeLabel.leadingAnchor.constraint(equalTo: view.centerXAnchor, constant: 10),
            timeLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            targetTileContainer.topAnchor.constraint(equalTo: stepsLabel.bottomAnchor, constant: 20),
            targetTileContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            targetTileContainer.widthAnchor.constraint(equalToConstant: tileSize),
            targetTileContainer.heightAnchor.constraint(equalToConstant: tileSize),
            
            targetTileImageView.topAnchor.constraint(equalTo: targetTileContainer.topAnchor, constant: 10),
            targetTileImageView.leadingAnchor.constraint(equalTo: targetTileContainer.leadingAnchor, constant: 10),
            targetTileImageView.trailingAnchor.constraint(equalTo: targetTileContainer.trailingAnchor, constant: -10),
            targetTileImageView.bottomAnchor.constraint(equalTo: targetTileContainer.bottomAnchor, constant: -10),
            
            maskView.topAnchor.constraint(equalTo: targetTileImageView.topAnchor),
            maskView.leadingAnchor.constraint(equalTo: targetTileImageView.leadingAnchor),
            maskView.trailingAnchor.constraint(equalTo: targetTileImageView.trailingAnchor),
            maskView.bottomAnchor.constraint(equalTo: targetTileImageView.bottomAnchor),
            
            revealButton.topAnchor.constraint(equalTo: targetTileContainer.bottomAnchor, constant: 20),
            revealButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            revealButton.widthAnchor.constraint(equalToConstant: 180),
            revealButton.heightAnchor.constraint(equalToConstant: 50),
            
            hintLabel.topAnchor.constraint(equalTo: revealButton.bottomAnchor, constant: 15),
            hintLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            hintLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            optionsScrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            optionsScrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            optionsScrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            optionsScrollView.heightAnchor.constraint(equalToConstant: optionSize + 20),
            
            optionsStackView.topAnchor.constraint(equalTo: optionsScrollView.topAnchor, constant: 10),
            optionsStackView.leadingAnchor.constraint(equalTo: optionsScrollView.leadingAnchor, constant: 20),
            optionsStackView.trailingAnchor.constraint(equalTo: optionsScrollView.trailingAnchor, constant: -20),
            optionsStackView.bottomAnchor.constraint(equalTo: optionsScrollView.bottomAnchor, constant: -10),
            optionsStackView.heightAnchor.constraint(equalToConstant: optionSize)
        ])
    }
    
    func setupActions() {
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        revealButton.addTarget(self, action: #selector(revealButtonTapped), for: .touchUpInside)
    }
    
    @objc func backButtonTapped() {
        showQuitConfirmation()
    }
    
    @objc func revealButtonTapped() {
        guard revealCount < maxRevealCount else { return }
        
        revealCount += 1
        steps += 1
        stepsLabel.text = "Steps: \(steps)"
        
        score = max(0, score - 30)
        scoreLabel.text = "Score: \(score)"
        
        holeRadius += radiusIncrement
        updateMaskHole()
        
        if revealCount >= maxRevealCount {
            revealButton.isEnabled = false
            revealButton.alpha = 0.5
            revealButton.setTitle("Fully Revealed", for: .normal)
        } else {
            revealButton.setTitle("Reveal More (\(maxRevealCount - revealCount))", for: .normal)
        }
    }
    
    func showQuitConfirmation() {
        timer?.invalidate()
        
        let alert = UIAlertController(
            title: "Quit Game",
            message: "You've reached Round \(currentRound)!\n\nScore: \(score)\nDo you want to quit?",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Continue", style: .default) { [weak self] _ in
            self?.startTimer()
        })
        
        alert.addAction(UIAlertAction(title: "Quit", style: .destructive) { [weak self] _ in
            guard let self = self else { return }
            let record = GameRecord(steps: self.steps, timeInSeconds: self.elapsedSeconds, score: self.score)
            GameRecordManager.shared.saveProgressiveRecord(record, round: self.currentRound)
            self.dismiss(animated: true)
        })
        
        present(alert, animated: true)
    }
}

