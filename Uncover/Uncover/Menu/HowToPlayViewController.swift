//
//  HowToPlayViewController.swift
//  Uncover
//
//  Created by Zhao on 2025/11/13.
//

import UIKit

class HowToPlayViewController: UIViewController {
    
    let backButton = UIButton.createBackButton()
    let titleLabel = UILabel()
    let scrollView = UIScrollView()
    let contentView = UIView()
    let instructionsLabel = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        setupActions()
    }
    
    func setupUI() {
        view.addBackgroundImage(named: "mahBackgroundImage", alpha: 0.3)
        
        backButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backButton)
        
        titleLabel.text = "How to Play"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 32)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center
        titleLabel.layer.shadowColor = UIColor.black.cgColor
        titleLabel.layer.shadowOffset = CGSize(width: 2, height: 2)
        titleLabel.layer.shadowOpacity = 0.8
        titleLabel.layer.shadowRadius = 3
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(titleLabel)
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        
        contentView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentView)
        
        instructionsLabel.numberOfLines = 0
        instructionsLabel.textColor = .white
        instructionsLabel.textAlignment = .left
        instructionsLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let instructions = """
        📱 CLASSIC MODE
        Guess the hidden mahjong tile to win!
        
        1️⃣ A mahjong tile appears at the top, covered by a mask with a small circular hole in the center.
        
        2️⃣ Study the visible portion through the hole to identify the tile.
        
        3️⃣ Select your answer from the tiles displayed at the bottom.
        
        4️⃣ Use "Reveal More" to enlarge the hole (up to 10 times).
        
        ⚠️ Each reveal: -50 points | Wrong guess: -30 points
        ✅ Correct guess = Auto-start new round!
        
        🏆 Scoring: 1,000 base + time/steps bonuses
        
        🚀 PROGRESSIVE MODE
        Start easy, get harder with each round!
        
        🌟 Round 1-3: Easy (Large hole, 15 reveals, 4 options)
        ⭐⭐ Round 4-6: Medium (Smaller hole, 13 reveals, 5 options)
        ⭐⭐⭐ Round 7+: Hard (Tiny hole, fewer reveals, more options)
        
        📈 Difficulty increases every 3 rounds:
        • Smaller initial hole
        • Fewer reveals allowed
        • More tile options
        • Higher rewards per round!
        
        🎯 Goal: How many rounds can you complete?
        
        💡 TIPS
        
        • Look carefully at patterns and colors
        • Use fewer reveals for higher scores
        • Progressive mode rewards consistency
        • Challenge yourself to beat your best round!
        
        🎉 Good luck and have fun!
        """
        
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = 8
        paragraphStyle.paragraphSpacing = 12
        
        let attributedText = NSMutableAttributedString(string: instructions)
        attributedText.addAttribute(.paragraphStyle, value: paragraphStyle, range: NSRange(location: 0, length: instructions.count))
        attributedText.addAttribute(.font, value: UIFont.systemFont(ofSize: 16, weight: .regular), range: NSRange(location: 0, length: instructions.count))
        
        instructionsLabel.attributedText = attributedText
        contentView.addSubview(instructionsLabel)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            backButton.widthAnchor.constraint(equalToConstant: 50),
            backButton.heightAnchor.constraint(equalToConstant: 50),
            
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 15),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            scrollView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            instructionsLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            instructionsLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            instructionsLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            instructionsLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
        ])
    }
    
    func setupActions() {
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
    }
    
    @objc func backButtonTapped() {
        dismiss(animated: true)
    }
}

