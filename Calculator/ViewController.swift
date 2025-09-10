//
//  ViewController.swift
//  Calculator
//
//  Created by Abhay Dixit on 09/09/25.
//

import UIKit

class ViewController: UIViewController {
    
   
    @IBOutlet weak var laNumbershow: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    var newOperation = true
    func addNumber(number:String){
        var textNumber = String(laNumbershow.text!)
        if newOperation{
            textNumber = ""
            newOperation = false
        }
        textNumber = textNumber + number
        laNumbershow.text = textNumber
    }
    
    @IBAction func bu0(_ sender: Any) {
        addNumber(number: "0")
    }
    
    @IBAction func budot(_ sender: Any) {
        addNumber(number: ".")
    }
    
    @IBAction func bu1(_ sender: Any) {
        addNumber(number: "1")
    }
    @IBAction func bu2(_ sender: Any) {
        addNumber(number: "2")
    }
    
    @IBAction func bu3(_ sender: Any) {
        addNumber(number: "3")
    }
    @IBAction func bu4(_ sender: Any) {
        addNumber(number: "4")
    }
    @IBAction func bu5(_ sender: Any) {
        addNumber(number: "5")
    }
    @IBAction func bu6(_ sender: Any) {
        addNumber(number: "6")
    }
    @IBAction func bu7(_ sender: Any) {
        addNumber(number: "7")
    }
    @IBAction func bu8(_ sender: Any) {
        addNumber(number: "8")
    }
    @IBAction func bu9(_ sender: Any) {
        addNumber(number: "9")
    }
    var op = "+"
    var number1 :Double?
    @IBAction func bumul(_ sender: Any) {
        
        number1 = Double(laNumbershow.text!)
        op = "*"
       
        newOperation = true
    }
    @IBAction func budivision(_ sender: Any) {
        number1 = Double(laNumbershow.text!)
        op = "/"
        newOperation = true
    }
    @IBAction func busubtract(_ sender: Any) {
        number1 = Double(laNumbershow.text!)
        op = "-"
        newOperation = true
    }
    @IBAction func buadd(_ sender: Any) {
        number1 = Double(laNumbershow.text!)
        op = "+"
        newOperation = true
    }
    
    @IBAction func buac(_ sender: Any) {
        laNumbershow.text = "0"
        newOperation = true
    }
    @IBAction func buminus(_ sender: Any) {
        var textNumber = String(laNumbershow.text!)
        if newOperation{
            textNumber = " "
            newOperation = false
        }
        textNumber = "-" + textNumber
        laNumbershow.text = textNumber
    }
    
    @IBAction func bupercent(_ sender: Any) {
        var number1 = Double(laNumbershow.text!)
        number1 = number1! / 100
        laNumbershow.text = String(number1!)
        newOperation = true
    }
    @IBAction func buequal(_ sender: Any) {
           let number2 = Double(laNumbershow.text!)
            var result: Double?
            
            switch op {
            case "*":
                result = number1! * number2!
            case "/":
                result = number1! / number2!
            case "-":
                result = number1! - number2!
            case "+":
                result = number1! + number2!
            default:
                result = 0.0
            }
        laNumbershow.text = String(result!)
            newOperation = true
        
    }
}
