//
//  LoginViewController.swift
//  ArtGallary
//
//  Created by User on 14/08/25.
//

import UIKit
import FirebaseAuth
import FirebaseDatabase
class LoginViewController: UIViewController {

    @IBOutlet weak var passwordTf: UITextField!
    @IBOutlet weak var emailTf: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(
                   red: 252/255.0,
                   green: 252/255.0,
                   blue: 228/255.0,
                   alpha: 1.0
               )
  
    }
    

    @IBAction func loginToFireBase(_ sender: UIButton) {
        Auth.auth().signIn(withEmail: emailTf.text!, password: passwordTf.text!) { authResult, error in
            
            
            if error == nil {
                print(" UID =\( authResult?.user.uid)")
                let storyboard =  UIStoryboard(name: "Main", bundle: nil)
        let homePage =  storyboard.instantiateViewController(identifier: "homePage") as! UITabBarController
                
                    if  let sceneDelegate = UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate {
                  sceneDelegate.window?.rootViewController = homePage
              }
            }else{
                print(error?.localizedDescription)
            }
        }
        
    }
}
