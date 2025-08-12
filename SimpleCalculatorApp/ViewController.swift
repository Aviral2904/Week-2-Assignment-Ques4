//
//  ViewController.swift
//  SimpleCalculatorApp
//
//  Created by Mishra, Aviral on 12/08/25.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var num1TextField: UITextField!
    
    @IBOutlet weak var num2TextField: UITextField!
    
    
    @IBOutlet weak var resultLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        resultLabel.text = "Result"
    }
    
    func getNumbers() -> (Double, Double)? {
            guard let num1 = Double(num1TextField.text ?? ""),
                  let num2 = Double(num2TextField.text ?? "") else {
                resultLabel.text = "Invalid input"
                resultLabel.textColor = .red
                return nil
            }
            return (num1, num2)
        }
    
    
    @IBAction func addTapped(_ sender: UIButton) {
        
        if let(n1, n2) = getNumbers() {
            resultLabel.text = "Result: \(n1+n2)"
            resultLabel.textColor = .black
        }
    }
    
    @IBAction func subtractTapped(_ sender: UIButton) {
        
        if let(n1, n2) = getNumbers() {
            resultLabel.text = "Result: \(n1-n2)"
            resultLabel.textColor = .black
        }
    }
    
    @IBAction func multiplyTapped(_ sender: UIButton) {
        
        if let(n1, n2) = getNumbers() {
            resultLabel.text = "Result: \(n1*n2)"
            resultLabel.textColor = .black
        }
    }
    
    
    @IBAction func divideTapped(_ sender: UIButton) {
        
        if let(n1,n2) = getNumbers(){
            if n2 != 0 {
                resultLabel.text = "Result: \(n1/n2)"
                resultLabel.textColor = .black
            }
            
            else {
                resultLabel.text = "Cannot divide by zero"
                resultLabel.textColor = .red
            }
        }
    }
    
    
    @IBAction func percentTapped(_ sender: UIButton) {
        
        if let(n1, n2) = getNumbers() {
            resultLabel.text = "Result: \((n1/n2) * 100)%"
            resultLabel.textColor = .black
        }
    }
    
}

