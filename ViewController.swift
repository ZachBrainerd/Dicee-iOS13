//
//  ViewController.swift
//  Dicee-iOS13
//
//  Created by Angela Yu on 11/06/2019.
//  Copyright © 2019 London App Brewery. All rights reserved.
//Enhancements Added:
//1. Animated Dice Roll
//Uses a UIImage array and animationImages to simulate rolling.
//Dice animate before landing on a final random value.
//2. Random Roll Duration
//Each roll lasts a random amount of time between 0.5–1.5 seconds.
//3. Roll History and Tally Report
//Stores every roll result in an array.
//Displays total roll count in a label.

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var diceImageView1: UIImageView!
    @IBOutlet weak var diceImageView2: UIImageView!
    @IBOutlet weak var rollCountLabel: UILabel!
    
    //Dice image array
    let diceImages: [UIImage] = [
        UIImage(named: "DiceOne")!,
        UIImage(named: "DiceTwo")!,
        UIImage(named: "DiceThree")!,
        UIImage(named: "DiceFour")!,
        UIImage(named: "DiceFive")!,
        UIImage(named: "DiceSix")!
    ]
    
    //Roll Variables and Array
    
    var rollHistory: [Int] = []
    var rollCounts: [Int: Int] = [:]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        rollCountLabel.text = "Rolls: 0"
    }
    
    @IBAction func rollButtonPressed(_ sender: UIButton) {
        
        
        //Random roll duration
        let rollDuration = Double.random(in: 0.5...1.5)
        
        //Start the animation
        diceImageView1.animationImages = diceImages.shuffled()
        diceImageView1.animationDuration = rollDuration
        diceImageView1.animationRepeatCount = 0
        diceImageView1.startAnimating()
        
        diceImageView2.animationImages = diceImages.shuffled()
        diceImageView2.animationDuration = rollDuration
        diceImageView2.animationRepeatCount = 0
        diceImageView2.startAnimating()
        
        //End the animation
        DispatchQueue.main.asyncAfter(deadline: .now() + rollDuration) {
            
            self.diceImageView1.stopAnimating()
            self.diceImageView2.stopAnimating()
            
            //Get random dice results
            let randomIndex1 = Int.random(in: 0..<self.diceImages.count)
            let randomIndex2 = Int.random(in: 0..<self.diceImages.count)
            
            self.diceImageView1.image = self.diceImages[randomIndex1]
            self.diceImageView2.image = self.diceImages[randomIndex2]
           
            let rollValue1 = randomIndex1 + 1
            let rollValue2 = randomIndex2 + 1
            
            //Store in roll history
            self.rollHistory.append(rollValue1)
            self.rollHistory.append(rollValue2)
            
            self.rollCounts[rollValue1, default: 0] += 1
            self.rollCounts[rollValue2, default: 0] += 1
            
            self.rollCountLabel.text = "Rolls: \(self.rollHistory.count / 2)"
            
            //Show roll history
            print("Roll History:", self.rollHistory)
            print("Roll Counts:", self.rollCounts)
        }
    }
}


