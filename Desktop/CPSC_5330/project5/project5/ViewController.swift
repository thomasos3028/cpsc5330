//
//  ViewController.swift
//  project5
//
//  Created by Thomas Shaffer on 2/8/26.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var storyLabel: UILabel!
    
    @IBOutlet weak var option1Button: UIButton!
    
    @IBOutlet weak var option2Button: UIButton!
    
    let adventure = AdventureModel()
    var currentIndex = 0

    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    func updateUI() {

        let node = adventure.nodes[currentIndex]
        storyLabel.text = node.story

        if let option1 = node.option1Text,
           let option2 = node.option2Text {

            // Normal decision state
            option1Button.isHidden = false
            option2Button.isHidden = false

            option1Button.setTitle(option1, for: .normal)
            option2Button.setTitle(option2, for: .normal)

        } else {

            // Ending state
            option1Button.isHidden = true

            option2Button.isHidden = false
            option2Button.setTitle("Restart Adventure", for: .normal)
        }
    }


 
    @IBAction func option1Tapped(_ sender: UIButton) {
        let nextIndex = 2 * currentIndex + 1
        if nextIndex < adventure.nodes.count {
            currentIndex = nextIndex
            updateUI()
        }
    }
    
    @IBAction func option2Tapped(_ sender: UIButton) {

            let node = adventure.nodes[currentIndex]

            if node.option1Text == nil && node.option2Text == nil {
                // Reset
                currentIndex = 0
            } else {
                // Normal right choice
                let nextIndex = 2 * currentIndex + 2
                if nextIndex < adventure.nodes.count {
                    currentIndex = nextIndex
                }
            }

            updateUI()
        }

    
}

