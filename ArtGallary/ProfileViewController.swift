//
//  ProfileViewController.swift
//  ArtGallary
//
//  Created by User on 23/08/25.
//

import UIKit
import FirebaseDatabase
import FirebaseAuth


class ProfileViewController: UIViewController {
    
    @IBOutlet weak var emailIdLbl: UILabel!
    @IBOutlet weak var nameLbl: UILabel!
    @IBOutlet weak var imgOutlet: UIImageView!
    var name = ["Personal Information","Password & Security","Notification","Settings","Terms & Policies","Log-Out"]
    var ref :DatabaseReference?
    let userId = Auth.auth().currentUser!.uid
    var imgArr1 :[UIImage?] = [UIImage(named: "person"),UIImage(named: "encrypted"),UIImage(named: "notifications"),UIImage(named: "settings"),UIImage(named: "info"),UIImage(named: "move_item")]
  
      
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(
                   red: 252/255.0,
                   green: 252/255.0,
                   blue: 228/255.0,
                   alpha: 1.0
               )
        imgOutlet.layer.cornerRadius = 20
        fetchCartData()
    } 

    override func viewWillAppear(_ animated: Bool) {
        let backButton = UIBarButtonItem(
                image: UIImage(systemName: "chevron.left"),
                style: .plain,
                target: self,
                action: #selector(backButtonTapped)
            )
        backButton.tintColor  =  UIColor(red: 159/255.0,green: 129/255.0,blue: 91/255.0,alpha: 1.0)
        navigationItem.leftBarButtonItem = backButton
        navigationItem.title = "Payment"
    }
   
    @objc func backButtonTapped () {
        let storyboard =  UIStoryboard(name: "Main", bundle: nil)
        let tabBar =  storyboard.instantiateViewController(identifier: "homePage") as! UITabBarController
        if let sceneDelegate = UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate{
            sceneDelegate.window?.rootViewController = tabBar
        }
    }
}

extension  ProfileViewController: UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return name.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! ProfileTableCell
        tableView.backgroundColor = UIColor(
            red: 252/255.0,
            green: 252/255.0,
            blue: 228/255.0,
            alpha: 1.0
        )
        cell.backgroundColor = UIColor(
            red: 252/255.0,
            green: 252/255.0,
            blue: 228/255.0,
            alpha: 1.0
        )
        cell.nameLbl.text = name[indexPath.row]
        cell.img1.image = imgArr1[indexPath.row]
        cell.img2.image = UIImage(named: "arrow_forward_ios")
        if indexPath.row == 5 {
            cell.nameLbl.textColor = .red
            cell.nameLbl.text = "Log Out"
            cell.img2.isHidden = true
        }
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.row == 5 {
            do {
                try Auth.auth().signOut()
                }catch let error {
                print(error.localizedDescription)
              }
   let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let authVC =  storyboard.instantiateViewController(identifier: "authNav") as! UINavigationController
            if  let sceneDelegate = UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate {
                sceneDelegate.window?.rootViewController = authVC
            }
            
        }
    }
    
}
extension ProfileViewController {
    func fetchCartData () {
        ref = Database.database().reference()
        ref?.child("users").child(userId).observeSingleEvent(of: .value, with: { snapshot in
            if snapshot.exists() {
                guard let dict = snapshot.value as? [String: Any] else {
                           print("No user data")
                           return
                       }
                let name = dict["name"] as? String ?? ""
                let email = dict["email"] as? String ?? ""
                self.nameLbl.text = name
                self.emailIdLbl.text = email
            }
        })
    }
  
}
//{
//    ref  =  Database.database().reference()
//    ref?.child("users").child(userID).child("autherid").observeSingleEvent(of: .value , with: { [self] snapshot in
//
//            if snapshot.exists(){
//                for child in snapshot.children{
//                    if let dict = (child as? DataSnapshot)?.value as? [String : Any] {
//                       if let id  = dict["id"] {
//                               updatedId.append(id as! Int)
//                          }
//                        if let name = dict["name"] {
//                               upadatedName.append(name as! String)
//                          }
//                        if let bookprice = dict["price"] {
//                               buybookPrice.append(bookprice as! Int)
//                        }
//                        if let quantity = dict["quantity"] {
//                               quantities.append(quantity as! String)
//                        }
//                        if let keysofAuther = dict["key"] {
//                               autherKeys.append(keysofAuther as! String)
//                        }
//                        if let finalPrice = dict["finalPrice"]{
//                            finalbookPrice.append(finalPrice as! Int)
//                        }
//                    }
//             }
//                DispatchQueue.main.async {
//                            self.collectionView.reloadData()
//                        }
//            }
//  })}
