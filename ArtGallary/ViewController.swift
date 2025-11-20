//
//  ViewController.swift
//  ArtGallary
//
//  Created by User on 14/08/25.
//

import UIKit
import FirebaseAuth
import FirebaseDatabase
class ViewController: UIViewController {
    
    @IBOutlet weak var cPasswordTf: UITextField!
    @IBOutlet weak var passWordTF: UITextField!
    @IBOutlet weak var numberTF: UITextField!
    @IBOutlet weak var emailTf: UITextField!
    @IBOutlet weak var nameTF: UITextField!
    var verificationID: String?
    static var body : [String:Any] = ["name":"","email":"", "contact":"", "password": ""]
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(
                   red: 252/255.0,
                   green: 252/255.0,
                   blue: 228/255.0,
                   alpha: 1.0
               )
    }

    @IBAction func registerAc(_ sender: UIButton) {
        Auth.auth().createUser(withEmail: emailTf.text! , password: passWordTF.text!) { result, error in
            if error == nil {
                Database.database().reference().child("users").child(result?.user.uid ?? "").updateChildValues(["name" :  self.nameTF.text! ,"email" : self.emailTf.text! ,"number" : self.numberTF.text!,])
                print("Register Firbase\(result?.user.uid ?? "")")
                 let newUser = NewUser(
                    name: self.nameTF.text ?? "",
                    email: self.emailTf.text ?? "",
                    contact: self.numberTF.text ?? "",
                    password: self.passWordTF.text ?? ""
                )
                ApiService.shared.adduserApi(user: newUser)
                guard let phoneNumber = self.numberTF.text else { return }
                  PhoneAuthProvider.provider().verifyPhoneNumber(phoneNumber, uiDelegate: nil) { verificationId, error in
                      if error == nil {
                          if let verificationId = verificationId {
                                           self.verificationID = verificationId
                                           UserDefaults.standard.set(verificationId, forKey: "authVerificationID")
                                           UserDefaults.standard.synchronize()
                                           print("erificationId: \(verificationId)")
                       
                              DispatchQueue.main.async {
                                  let storyboard = UIStoryboard(name: "Main", bundle: nil)
                                  let otpVC = self.storyboard?.instantiateViewController(withIdentifier: "OtpViewController") as! OtpViewController
                                  self.navigationController?.pushViewController(otpVC, animated: true)
                              }
                        }
                      } else {
                          print("Unable to get verificationId \(error?.localizedDescription)")
                      }
                 }
            }else {
                print(error?.localizedDescription ?? "")
            }
        }
    }
    @IBAction func loginuser(_ sender: UIButton) {
        guard let user_ID = UserDefaults.standard.string(forKey: "user_Id") else {
            print("⚠️ No user logged in. Redirecting to login page...")
            DispatchQueue.main.async {
                let vc = self.storyboard?.instantiateViewController(withIdentifier: "LoginViewController") as! LoginViewController
                self.navigationController?.pushViewController(vc, animated: true)
            }
            return
        }

    }
}

