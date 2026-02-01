//
//  ViewController.swift
//  Project4
//
//  Created by Thomas Shaffer on 1/29/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var feelingLable: UILabel!
    
    @IBOutlet weak var dateFeeling: UILabel!
    
    
    @IBOutlet weak var datePicker: UIDatePicker!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    var currentEmoji = "happy"
    @IBAction func feelingSelected(_ sender: UISlider) {
      
        if (Int(sender.value)) >= 81 {
            
            feelingLable.text="Feeling: Very Happy 😄"
            currentEmoji = "😄"
            
        } else if (Int(sender.value)) >= 61 {
            
            feelingLable.text="Feeling: Happy 🙂"
            currentEmoji = "🙂"
            
        } else if (Int(sender.value)) >= 41 {
            
            feelingLable.text="Feeling: Neutral 😐"
            currentEmoji = "😐"
            
        } else if (Int(sender.value)) >= 21 {
            
            feelingLable.text="Feeling: Sad 🙁"
            currentEmoji = "🙁"
            
        } else {
            
            feelingLable.text="Feeling: Very Sad 😢"
             currentEmoji = "😢"
        }
    }
    
    
    @IBAction func saveFeeling(_ sender: UIButton) {

  
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        formatter.timeStyle = .none

        let cleanDate = formatter.string(from: datePicker.date)

  
        dateFeeling.text = "On \(cleanDate), you felt \(currentEmoji)"
    }

    
    
    
}
