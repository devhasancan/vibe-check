//
//  ViewController.swift
//  Vibe Check
//
//  Created by Can 🚀 on 3.03.2026.
//

import UIKit
import CoreML
import NaturalLanguage

class ViewController: UIViewController {

    @IBOutlet weak var backgroundView: UIView!
    @IBOutlet weak var textField: UITextField!
    @IBOutlet weak var sentimentLabel: UILabel!
    
    var sentimentPredictor: NLModel?
    var redditManager = RedditManager()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        wakeUpAI()
        redditManager.delegate = self
    }

    @IBAction func predictPressed(_ sender: UIButton) {
        if let searchedText = textField.text, !searchedText.isEmpty {
            redditManager.fetchPosts(for: searchedText)
        }
    }
    
    func wakeUpAI() {
        do {
            let config = MLModelConfiguration()
            let vibeCheckModel = try VibeCheckTextClassifierModel(configuration: config)
            let model = try NLModel(mlModel: vibeCheckModel.model)
            sentimentPredictor = model
        } catch {
            print(error)
        }
    }
    
}

//MARK: - RedditManagerDelegateMethods

extension ViewController: RedditManagerDelegate {
    func didUpdatePosts(_ posts: [String]) {
        DispatchQueue.main.async {
            var sentimentScore = 0
            
            for p in posts {
                if let prediction = self.sentimentPredictor?.predictedLabel(for: p) {
                    if prediction == "Positive" {
                        sentimentScore += 1
                    } else if prediction == "Negative" {
                        sentimentScore -= 1
                    }
                }
            }
            
            if sentimentScore > 0 {
                self.sentimentLabel.text = "😍"
            } else if sentimentScore < 0 {
                self.sentimentLabel.text = "😡"
            } else {
                self.sentimentLabel.text = "😐"
            }
            print(sentimentScore)
        }
    }
    
    func didFailWithError(error: any Error) {
        print(error.localizedDescription)
    }
    
    
}
