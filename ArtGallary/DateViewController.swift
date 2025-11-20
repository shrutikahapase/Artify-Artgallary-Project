//
//  DateViewController.swift
//  ArtGallary
//
//  Created by User on 13/11/25.
//

import UIKit

class DateViewController: UIViewController {

    @IBOutlet weak var stepperValue: UIStepper!
    
    @IBOutlet weak var payBtn: UIButton!
    @IBOutlet weak var totalprice: UILabel!
    @IBOutlet weak var datepicker: UIDatePicker!
    @IBOutlet weak var count: UILabel!
    var total : Int?
    var priceOFpainting : Int?
    var clr1  =   UIColor( red: 252/255.0,green: 252/255.0,blue: 228/255.0,alpha: 1.0)
    var clr2  =  UIColor(red: 159/255.0,green: 129/255.0,blue: 91/255.0,alpha: 1.0)
    
    override func viewDidLoad() {
        super.viewDidLoad()
//       stepperValue.addTarget(self, action:  #selector(stepperSelected), for: .valueChanged) 
        setupUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        let backButton = UIBarButtonItem(
                image: UIImage(systemName: "chevron.left"),
                style: .plain,
                target: self,
                action: #selector(backButtonTapped)
            )
        backButton.tintColor  = clr2
        navigationController?.navigationBar.prefersLargeTitles = false
        navigationItem.leftBarButtonItem = backButton
        navigationItem.title = "Booking"
        navigationController?.navigationBar.titleTextAttributes = [
            .foregroundColor: clr2
        ]
    }
    func setupUI() {
        view.backgroundColor = clr1
        payBtn.setTitle("Proceed To Pay", for: .normal)
        payBtn.backgroundColor = clr2
        payBtn.layer.cornerRadius = 15
        payBtn.tintColor  = clr1
        count.text = "1"
           let quantity = Int(count.text!) ?? 1
       total = quantity * (priceOFpainting ?? 1)
        totalprice.text = "\(total ?? 1)"
        
    }
    @IBAction func bookBtton(_ sender: UIButton) {
        let vc =  storyboard?.instantiateViewController(withIdentifier: "PaymentVC") as! PaymentVC
        vc.flowSource = .booking
        vc.totalprice = total ?? 1
        navigationController?.pushViewController(vc, animated: true )
    }
    @IBAction func stepper(_ sender: UIStepper) {
        let val  = Int(sender.value)
        count.text = "\(val)"
        let quantity = Int(count.text!) ?? 1
        total = quantity * (priceOFpainting ?? 1)
        totalprice.text = "\(total ?? 1)"
    }
    @objc func backButtonTapped () {
        navigationController?.popViewController(animated: true)
    }
//    @objc func dateSelected () {
//        var dateformatter = DateFormatter()
//        dateformatter.dateStyle = .medium
//        let date = dateformatter.string(from: datepicker.date)
//
//        print(datepicker.date)
//    }
//    @objc func stepperSelected(_ sender : UIStepper) {
//        let val  = Int(sender.value)
//        count.text = "\(val)"
//
//
//    }
}
