//
//  CalculatorViewController.swift
//  Tipsy
//
//  Created by Kubra Bozdogan on 8/1/25.
//

import UIKit
import SwiftUI

class CalculatorViewController: UIViewController {
    @IBOutlet weak var billTextField: UITextField!
    @IBOutlet weak var zeroPctButton: UIButton!
    @IBOutlet weak var tenPctButton: UIButton!
    @IBOutlet weak var twentyPctButton: UIButton!
    @IBOutlet weak var splitNumberLabel: UILabel!
    
    
    var tip = 0.10
    var numberOfPeople = 2
    let enterBill = 0.0
    var splitedValue = "0.0"
    var viewLabel = "Split between nil, with nil tip"
    var selectedTip = "10%"
    
    
    @IBAction func tipChanged(_ sender: UIButton) {
        zeroPctButton.isSelected = false
        tenPctButton.isSelected = false
        twentyPctButton.isSelected = false
        sender.isSelected = true
        
        //print(sender.currentTitle!.replacingOccurrences(of: "%", with: ""))
        
        //print(sender.currentTitle!.dropLast())
        
        let selectedTip = sender.currentTitle!
        print(selectedTip)
        
        let tipWithoutPercentSign = Double(String(sender.currentTitle!.dropLast()))
        
        tip = tipWithoutPercentSign! / 100
        
        billTextField.endEditing(true)
    }
    
    @IBAction func stepperValueChanged(_ sender: UIStepper) {
        let stepperValue = Int(sender.value)
        if stepperValue > numberOfPeople {
            numberOfPeople += 1
        } else {
            numberOfPeople -= 1
        }
        
        splitNumberLabel.text = String(stepperValue)
    }
    @IBAction func calculatePressed(_ sender: UIButton) {
        
        let enterBill = Float(billTextField.text!)
        
        let totalAmount = (enterBill! * (1 + Float(tip)))
        
        let calculateAmount = Float(totalAmount) / Float(numberOfPeople)
        splitedValue = String(format: "%.2f", calculateAmount)
        viewLabel = "Split between \(numberOfPeople), with \(selectedTip) tip"
        print(splitedValue)
        
        self.performSegue(withIdentifier: "goToResult", sender: self)
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
        if segue.identifier == "goToResult" {
            let destinationVC = segue.destination as! ResultsViewController
            destinationVC.splitedValue = splitedValue
            destinationVC.viewLabel = viewLabel
        }
    }
}
