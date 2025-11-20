//
//  OtpViewController.swift
//  ArtGallary
//
//  Created by User on 19/08/25.
//

import UIKit
import FirebaseAuth
class OtpViewController: UIViewController , UITextFieldDelegate{
    @IBOutlet weak var otpTf4: UITextField!
    @IBOutlet weak var otpTf3: UITextField!
    @IBOutlet weak var otpTf1: UITextField!
    @IBOutlet weak var otpTf2: UITextField!
    @IBOutlet weak var otpTf6: UITextField!
    @IBOutlet weak var otpTf5: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(
                   red: 252/255.0,
                   green: 252/255.0,
                   blue: 228/255.0,
                   alpha: 1.0
               )
        otpTf1.addTarget(self, action: #selector(textfieldChange(_:)), for: .editingChanged)
          otpTf2.addTarget(self, action: #selector(textfieldChange(_:)), for: .editingChanged)
          otpTf3.addTarget(self, action: #selector(textfieldChange(_:)), for: .editingChanged)
          otpTf4.addTarget(self, action: #selector(textfieldChange(_:)), for: .editingChanged)
           otpTf5.addTarget(self, action: #selector(textfieldChange(_:)), for: .editingChanged)
          otpTf6.addTarget(self, action: #selector(textfieldChange(_:)), for: .editingChanged)
      }
    override func viewWillAppear(_ animated: Bool) {
       super.viewWillAppear(animated)
        otpTf1.becomeFirstResponder()
    }
    
    
    @objc func textfieldChange(_ textfield : UITextField) {
        let text = textfield.text
        if text?.utf16.count == 1 {
            
            switch textfield {
            case otpTf1 :
                otpTf2.becomeFirstResponder()
                break
            case otpTf2 :
                otpTf3.becomeFirstResponder()
                break
            case otpTf3 :
                otpTf4.becomeFirstResponder()
                break
            case otpTf4 :
                otpTf5.becomeFirstResponder()
                break
            case otpTf5 :
                otpTf6.becomeFirstResponder()
                break
            case otpTf6 :
                otpTf6.resignFirstResponder()
            default :
                break
            }
        }
    }
    
    @IBAction func verifyOtp(_ sender: UIButton) {
        
        guard let verificationcode = UserDefaults.standard.string(forKey:"authVerificationID" ) else { return}
        let part1 = (otpTf1.text ?? "") + (otpTf2.text ?? "") + (otpTf3.text ?? "")
        let part2 = (otpTf4.text ?? "") + (otpTf5.text ?? "") + (otpTf6.text ?? "")
        let otpCode = part1 + part2
        let credential = PhoneAuthProvider.provider().credential(withVerificationID: verificationcode , verificationCode: otpCode)
        
            Auth.auth().signIn(with: credential) { authResult, error in
                if let error = error {
                    print("Error verifying OTP: \(error.localizedDescription)")
                    return
                }
                let storyboard = UIStoryboard(name: "Main", bundle: nil)
                let otpVC = storyboard.instantiateViewController(withIdentifier: "LoginViewController" ) as! LoginViewController
                self.navigationController?.pushViewController(otpVC, animated: true)
            }
            
        
    }
}
