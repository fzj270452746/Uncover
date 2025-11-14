//
//  ProgressiveGameViewController+Extension.swift
//  Uncover
//
//  Created by Zhao on 2025/11/13.
//

import UIKit

extension ProgressiveGameViewController {
    
    func startNewRound() {
        allTiles = MahTile.getAllTiles()
        revealCount = 0
        
        // 计算难度参数
        calculateDifficultyParameters()
        
        // 更新UI
        roundLabel.text = "Round: \(currentRound)"
        updateDifficultyDisplay()
        stepsLabel.text = "Steps: \(steps)"
        scoreLabel.text = "Score: \(score)"
        revealButton.isEnabled = true
        revealButton.alpha = 1.0
        revealButton.setTitle("Reveal More (\(maxRevealCount))", for: .normal)
        hintLabel.alpha = 0
        
        maskView.alpha = 1.0
        
        selectRandomTargetAndOptions()
        updateMaskHole()
        
        if currentRound == 1 {
            startTimer()
        }
        
        // 显示难度提升提示
        if currentRound > 1 {
            showDifficultyMessage()
        }
    }
    
    func calculateDifficultyParameters() {
        // 每3轮增加一级难度
        currentDifficulty = (currentRound - 1) / 3 + 1
        
        // 初始孔洞半径递减（从40降到10）
        initialHoleRadius = max(10, 40 - CGFloat(currentDifficulty - 1) * 5)
        holeRadius = initialHoleRadius
        
        // 每次增量递减（从15降到5）
        radiusIncrement = max(5, 15 - CGFloat(currentDifficulty - 1) * 2)
        
        // 最大揭示次数递减（从15降到5）
        maxRevealCount = max(5, 15 - (currentDifficulty - 1) * 2)
        
        // 选项数量递增（从4增到8）
        let isIPad = UIDevice.current.userInterfaceIdiom == .pad
        let maxOptions = isIPad ? 10 : 8
        numberOfOptions = min(maxOptions, 4 + (currentDifficulty - 1))
    }
    
    func updateDifficultyDisplay() {
        var stars = ""
        for _ in 0..<min(currentDifficulty, 5) {
            stars += "⭐"
        }
        if currentDifficulty > 5 {
            stars += "+\(currentDifficulty - 5)"
        }
        difficultyLabel.text = "Difficulty: \(stars)"
    }
    
    func showDifficultyMessage() {
        let message = "Round \(currentRound) - Difficulty increased!"
        hintLabel.text = message
        hintLabel.textColor = UIColor(red: 1.0, green: 0.85, blue: 0.5, alpha: 1.0)
        
        UIView.animate(withDuration: 0.3) {
            self.hintLabel.alpha = 1.0
        } completion: { _ in
            UIView.animate(withDuration: 0.3, delay: 1.5, options: []) {
                self.hintLabel.alpha = 0
            }
        }
    }
    
    func selectRandomTargetAndOptions() {
        guard let randomTile = allTiles.randomElement() else { return }
        currentTargetTile = randomTile
        targetTileImageView.image = randomTile.image.withRoundedCorners(radius: 12)
        
        var options = [randomTile]
        var availableTiles = allTiles.filter { $0.id != randomTile.id }
        
        while options.count < numberOfOptions && !availableTiles.isEmpty {
            if let tile = availableTiles.randomElement() {
                options.append(tile)
                availableTiles.removeAll { $0.id == tile.id }
            }
        }
        
        optionTiles = options.shuffled()
        displayOptions()
    }
    
    func displayOptions() {
        optionsStackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        
        let isIPad = UIDevice.current.userInterfaceIdiom == .pad
        let optionSize: CGFloat = isIPad ? 120 : 90
        
        for (index, tile) in optionTiles.enumerated() {
            let button = UIButton(type: .custom)
            button.setImage(tile.image, for: .normal)
            button.imageView?.contentMode = .scaleAspectFit
            button.imageView?.layer.cornerRadius = 12
            button.imageView?.clipsToBounds = true
            button.backgroundColor = UIColor(white: 1.0, alpha: 0.15)
            button.layer.cornerRadius = 10
            button.layer.borderWidth = 2
            button.layer.borderColor = UIColor(red: 0.8, green: 0.6, blue: 0.4, alpha: 1.0).cgColor
            button.layer.shadowColor = UIColor.black.cgColor
            button.layer.shadowOffset = CGSize(width: 0, height: 2)
            button.layer.shadowOpacity = 0.3
            button.layer.shadowRadius = 4
            button.tag = index
            button.addTarget(self, action: #selector(optionTapped(_:)), for: .touchUpInside)
            
            button.translatesAutoresizingMaskIntoConstraints = false
            button.widthAnchor.constraint(equalToConstant: optionSize).isActive = true
            button.heightAnchor.constraint(equalToConstant: optionSize).isActive = true
            
            optionsStackView.addArrangedSubview(button)
        }
    }
    
    @objc func optionTapped(_ sender: UIButton) {
        guard let currentTargetTile = currentTargetTile else { return }
        
        let selectedTile = optionTiles[sender.tag]
        steps += 1
        stepsLabel.text = "Steps: \(steps)"
        
        if selectedTile.id == currentTargetTile.id {
            handleCorrectGuess(sender)
        } else {
            handleIncorrectGuess(sender)
        }
    }
    
    func handleCorrectGuess(_ button: UIButton) {
        button.backgroundColor = UIColor.green.withAlphaComponent(0.5)
        button.layer.borderColor = UIColor.green.cgColor
        button.pulse()
        
        // 增加分数奖励
        let roundBonus = currentRound * 50
        score += roundBonus
        scoreLabel.text = "Score: \(score)"
        
        showHint("Correct! +\(roundBonus) points! 🎉", color: UIColor.green)
        
        UIView.animate(withDuration: 0.5, delay: 0, options: [.curveEaseOut], animations: {
            self.maskView.alpha = 0
        })
        
        // 保存当前记录
        let record = GameRecord(steps: steps, timeInSeconds: elapsedSeconds, score: score)
        GameRecordManager.shared.saveProgressiveRecord(record, round: currentRound)
        
        // 进入下一轮
        currentRound += 1
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            self.startNewRound()
        }
    }
    
    func handleIncorrectGuess(_ button: UIButton) {
        button.backgroundColor = UIColor.red.withAlphaComponent(0.5)
        button.layer.borderColor = UIColor.red.cgColor
        button.shake()
        
        score = max(0, score - 50)
        scoreLabel.text = "Score: \(score)"
        
        showHint("Wrong! Try again! -50 points", color: UIColor.red)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            UIView.animate(withDuration: 0.3) {
                button.backgroundColor = UIColor(white: 1.0, alpha: 0.15)
                button.layer.borderColor = UIColor(red: 0.8, green: 0.6, blue: 0.4, alpha: 1.0).cgColor
            }
        }
    }
    
    func showHint(_ text: String, color: UIColor) {
        hintLabel.text = text
        hintLabel.textColor = color
        
        UIView.animate(withDuration: 0.3) {
            self.hintLabel.alpha = 1.0
        } completion: { _ in
            UIView.animate(withDuration: 0.3, delay: 1.5, options: []) {
                self.hintLabel.alpha = 0
            }
        }
    }
    
    func updateMaskHole() {
        let maskBounds = maskView.bounds
        let center = CGPoint(x: maskBounds.midX, y: maskBounds.midY)
        
        let path = UIBezierPath(roundedRect: maskBounds, cornerRadius: 12)
        let circlePath = UIBezierPath(arcCenter: center, radius: holeRadius, startAngle: 0, endAngle: .pi * 2, clockwise: true)
        path.append(circlePath)
        path.usesEvenOddFillRule = true
        
        holeShapeLayer.path = path.cgPath
        holeShapeLayer.fillRule = .evenOdd
        holeShapeLayer.fillColor = UIColor.black.cgColor
        
        maskView.layer.mask = holeShapeLayer
        
        UIView.animate(withDuration: 0.3) {
            self.maskView.layoutIfNeeded()
        }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        updateMaskHole()
    }
    
    func startTimer() {
        startTime = Date()
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            self.elapsedSeconds += 1
            let minutes = self.elapsedSeconds / 60
            let seconds = self.elapsedSeconds % 60
            self.timeLabel.text = String(format: "Time: %02d:%02d", minutes, seconds)
        }
    }
}

