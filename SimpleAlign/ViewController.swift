//
//  ViewController.swift
//  SimpleAlign
//
//  Created by MAC on 04/06/2025.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var headerText: UILabel!
    
    @IBOutlet weak var leftAlignButton: UIButton!
    @IBOutlet weak var centreAlignButton: UIButton!
    @IBOutlet weak var rightAlignButton: UIButton!
    
    func changeButtonBackgroundColor(left: UIColor = .systemYellow, centre: UIColor = .systemYellow, right: UIColor = .systemYellow) {
        leftAlignButton.backgroundColor = left
        centreAlignButton.backgroundColor = centre
        rightAlignButton.backgroundColor = right
    }
    
    func changeButtonTintColor(left: UIColor = .tintColor, centre: UIColor = .tintColor, right: UIColor = .tintColor) {
        leftAlignButton.tintColor = left
        centreAlignButton.tintColor = centre
        rightAlignButton.tintColor = right
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        headerText.text = "Welcome!"
        headerText.textColor = UIColor.systemYellow
        changeButtonBackgroundColor()
    }

    @IBAction func leftAlign(_ sender: UIButton) {
        
        headerText.textAlignment = NSTextAlignment.left
        headerText.textColor = UIColor.systemPurple
        
        changeButtonBackgroundColor(left: .systemPurple)
        changeButtonTintColor(left: .systemYellow)
    }
    
    @IBAction func centreAlign(_ sender: Any) {
        
        
        headerText.textAlignment = NSTextAlignment.center
        headerText.textColor = UIColor.systemIndigo
        
        changeButtonBackgroundColor(centre: .systemIndigo)
        changeButtonTintColor(centre: .systemYellow)
    }
    
    @IBAction func rightAlign(_ sender: Any) {
        let deepBlue = UIColor(red: 0.0/255.0, green: 21.0/255.0, blue: 173.0/255.0, alpha: 1.0)
        
        headerText.textAlignment = NSTextAlignment.right
        headerText.textColor = deepBlue
       
        changeButtonBackgroundColor(right: deepBlue)
        changeButtonTintColor(right: .systemYellow)
    }
}

