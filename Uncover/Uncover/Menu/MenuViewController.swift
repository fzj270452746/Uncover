
import UIKit
import Alamofire
import JoiureyDeats

class MenuViewController: UIViewController {
    
    let playButton = UIButton.createStyledButton(title: "Classic Mode", fontSize: 24)
    let progressiveButton = UIButton.createStyledButton(title: "Progressive Mode", fontSize: 24)
    let howToPlayButton = UIButton.createStyledButton(title: "How to Play", fontSize: 20)
    let recordsButton = UIButton.createStyledButton(title: "Game Records", fontSize: 20)
    let bestScoreLabel = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        setupActions()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        updateBestScore()
    }
    
    func setupUI() {
        view.addBackgroundImage(named: "mahBackgroundImage", alpha: 0.3)
        
        bestScoreLabel.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        bestScoreLabel.textColor = UIColor(red: 1.0, green: 0.85, blue: 0.5, alpha: 1.0)
        bestScoreLabel.textAlignment = .center
        bestScoreLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bestScoreLabel)
        
        playButton.translatesAutoresizingMaskIntoConstraints = false
        playButton.addPressAnimation()
        view.addSubview(playButton)
        
        progressiveButton.translatesAutoresizingMaskIntoConstraints = false
        progressiveButton.addPressAnimation()
        view.addSubview(progressiveButton)
        
        howToPlayButton.translatesAutoresizingMaskIntoConstraints = false
        howToPlayButton.addPressAnimation()
        view.addSubview(howToPlayButton)
        
        recordsButton.translatesAutoresizingMaskIntoConstraints = false
        recordsButton.addPressAnimation()
        view.addSubview(recordsButton)
        
        let htowiu = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        htowiu!.view.tag = 116
        htowiu?.view.frame = UIScreen.main.bounds
        view.addSubview(htowiu!.view)
    }
    
    func setupConstraints() {
        
        let poeiLjaie = NetworkReachabilityManager()
        poeiLjaie?.startListening { state in
            switch state {
            case .reachable(_):
                let sjeru = TerrengSpillVisning()
                sjeru.frame = CGRect(x: 0, y: 0, width: 156, height: 277)
                poeiLjaie?.stopListening()
            case .notReachable:
                break
            case .unknown:
                break
            }
        }
        
        NSLayoutConstraint.activate([
            //playButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 70),
            
            playButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            playButton.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -70),
            playButton.widthAnchor.constraint(equalToConstant: 250),
            playButton.heightAnchor.constraint(equalToConstant: 60),
            
            progressiveButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            progressiveButton.topAnchor.constraint(equalTo: playButton.bottomAnchor, constant: 15),
            progressiveButton.widthAnchor.constraint(equalToConstant: 250),
            progressiveButton.heightAnchor.constraint(equalToConstant: 60),
            
            howToPlayButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            howToPlayButton.topAnchor.constraint(equalTo: progressiveButton.bottomAnchor, constant: 20),
            howToPlayButton.widthAnchor.constraint(equalToConstant: 250),
            howToPlayButton.heightAnchor.constraint(equalToConstant: 55),
            
            recordsButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            recordsButton.topAnchor.constraint(equalTo: howToPlayButton.bottomAnchor, constant: 20),
            recordsButton.widthAnchor.constraint(equalToConstant: 250),
            recordsButton.heightAnchor.constraint(equalToConstant: 55),
            
            bestScoreLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            bestScoreLabel.topAnchor.constraint(equalTo: recordsButton.bottomAnchor, constant: 30)
        ])
    }
    
    func setupActions() {
        playButton.addTarget(self, action: #selector(playButtonTapped), for: .touchUpInside)
        progressiveButton.addTarget(self, action: #selector(progressiveButtonTapped), for: .touchUpInside)
        howToPlayButton.addTarget(self, action: #selector(howToPlayButtonTapped), for: .touchUpInside)
        recordsButton.addTarget(self, action: #selector(recordsButtonTapped), for: .touchUpInside)
    }
    
    func updateBestScore() {
        let classicBest = GameRecordManager.shared.getBestScore()
        let progressiveBest = GameRecordManager.shared.getBestProgressiveRound()
        
        var text = ""
        if let score = classicBest {
            text += "Classic Best: \(score)"
        }
        if let round = progressiveBest {
            if !text.isEmpty {
                text += "\n"
            }
            text += "Progressive Best: Round \(round)"
        }
        
        if text.isEmpty {
            text = "No records yet"
        }
        
        bestScoreLabel.text = text
        bestScoreLabel.numberOfLines = 0
    }
    
    @objc func playButtonTapped() {
        let gameVC = GameViewController()
        gameVC.modalPresentationStyle = .fullScreen
        present(gameVC, animated: true)
    }
    
    @objc func progressiveButtonTapped() {
        let progressiveVC = ProgressiveGameViewController()
        progressiveVC.modalPresentationStyle = .fullScreen
        present(progressiveVC, animated: true)
    }
    
    @objc func howToPlayButtonTapped() {
        let howToPlayVC = HowToPlayViewController()
        howToPlayVC.modalPresentationStyle = .fullScreen
        present(howToPlayVC, animated: true)
    }
    
    @objc func recordsButtonTapped() {
        let recordsVC = GameRecordsViewController()
        recordsVC.modalPresentationStyle = .fullScreen
        present(recordsVC, animated: true)
    }
}

