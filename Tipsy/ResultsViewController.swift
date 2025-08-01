//
//ResultsViewController.swift
//  Tipsy
//
//  Created by Kubra Bozdogan on 8/1/25.
//

import UIKit

class ResultsViewController: UIViewController {
    var splitedValue : String?
    var viewLabel : String?
    
    @IBOutlet weak var totalLabel: UILabel!
    @IBOutlet weak var settingsLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        totalLabel.text = splitedValue
        settingsLabel.text = viewLabel
        // Do any additional setup after loading the view.
    }
    
    @IBAction func recalculatePressed(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }
}
