//
//  PaymentVC.swift
//  ArtGallary
//
//  Created by User on 25/10/25.
//

import UIKit

class PaymentVC: UIViewController {

    @IBOutlet weak var chargerslbl: UILabel!
    @IBOutlet weak var totalPrice: UILabel!
    @IBOutlet weak var paintingprice: UILabel!
    @IBOutlet weak var deliveryfees: UILabel!
    var imgArr :[UIImage?] = [UIImage(named: "Google Pay"),UIImage(named: "Phonepe"),UIImage(named: "Card")]
    var payment = ["Google Pay" , "Phonepe", "Card"]
    var paydetails = ["4564979886","4564979886@ybl","SBI"]
    var selectedIndex: IndexPath? = IndexPath(row: 0, section: 0)
    var totalprice: Int = 0
    var  flowSource: PaymentFlowSource = .booking  
    @IBOutlet weak var paymentTbleView: UITableView!
    
    @IBOutlet weak var payBtn: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUi()
        deliveryDetails ()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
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
    func setupUi (){        view.backgroundColor =  UIColor(
       red: 252/255.0,
       green: 252/255.0,
       blue: 228/255.0,
       alpha: 1.0
   )
   navigationController?.navigationBar.titleTextAttributes = [
       .foregroundColor: UIColor(
           red: 252/255.0,
           green: 252/255.0,
           blue: 228/255.0,
           alpha: 1.0
       )
   ]
   payBtn.layer.cornerRadius = 15
        
}
    func deliveryDetails () {
        switch (flowSource) {
        case .trending:
            paintingprice.text = "₹\(String(totalprice))"
            chargerslbl.text = "Delivery Fee"
            deliveryfees.text = "₹45"
            totalPrice.text = "₹\(String(45 + totalprice))"
            payBtn.setTitle("Pay\(totalPrice.text ?? "1")", for: .normal)
            break
        case .booking:
            paintingprice.text =  "₹\(String(totalprice))"
            chargerslbl.text = "Charges"
            deliveryfees.text = "₹45"
            totalPrice.text = "₹\(String(45 + totalprice))"
            payBtn.setTitle("Pay \(totalPrice.text ?? "1")", for: .normal)
            break
            
        case .cart:
            paintingprice.text = "₹\(String(totalprice))"
            chargerslbl.text = "Delivery Fee"
            deliveryfees.text = "₹45"
            totalPrice.text = "₹\(String(45 + totalprice))"
            payBtn.setTitle("Pay\(totalPrice.text ?? "1")", for: .normal)
            break
        }
      
    }
    func animatePayButton() {
        UIView.animate(withDuration: 0.1,
                       animations: {
                           self.payBtn.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
                       }) { _ in
            UIView.animate(withDuration: 0.1) {
                self.payBtn.transform = CGAffineTransform.identity
            }
        }
    }
    @IBAction func payBtn(_ sender: UIButton) {
        playGPayAnimation()
        self.tabBarController?.tabBar.isHidden = false
        switch (flowSource) {
        case .trending:
            let storyboard =  UIStoryboard(name: "Main", bundle: nil)
            tabBarController?.tabBar.isHidden = false
            self.navigationController?.popToRootViewController(animated: true)

                break
            
        case .booking:
            let storyboard =  UIStoryboard(name: "Main", bundle: nil)
            tabBarController?.tabBar.isHidden = false
            self.navigationController?.popToRootViewController(animated: true)

                    break
                
                case .cart:
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
                   let userId = UserDefaults.standard.string(forKey: "user_Id") ?? ""

                   ApiService.shared.clearCartItems(userid: userId) {
                       let tabBar = storyboard.instantiateViewController(identifier: "homePage") as! UITabBarController

                       DispatchQueue.main.async {
                           if let sceneDelegate = UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate {
                               sceneDelegate.window?.rootViewController = tabBar
                           }
                       }
                   }
            break
               }
      
                }
            
     
    func playGPayAnimation() {

        print("🔔 playGPayAnimation CALLED")  // Debug check

        // Ensure layout is ready
        self.payBtn.layoutIfNeeded()

        // Create ripple view exactly on top of button
        let ripple = UIView(frame: payBtn.bounds)
        ripple.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.3)
        ripple.layer.cornerRadius = payBtn.layer.cornerRadius
        ripple.isUserInteractionEnabled = false
        ripple.transform = CGAffineTransform(scaleX: 0.1, y: 0.1)
        ripple.alpha = 1

        // Add ripple INSIDE button
        payBtn.addSubview(ripple)

        // 1️⃣ Ripple (GPay effect)
        UIView.animate(withDuration: 0.45,
                       delay: 0,
                       options: [.curveEaseOut],
                       animations: {
            ripple.transform = CGAffineTransform(scaleX: 2.5, y: 2.5)
            ripple.alpha = 0
        }) { _ in
            ripple.removeFromSuperview()
        }

        // 2️⃣ Button Tap Shrink Animation
        UIView.animate(withDuration: 0.1, animations: {
            self.payBtn.transform = CGAffineTransform(scaleX: 0.93, y: 0.93)
        }) { _ in
            UIView.animate(withDuration: 0.15) {
                self.payBtn.transform = .identity
            }
        }
    }



    @objc func backButtonTapped() {
        switch (flowSource) {
        case .trending:
            self.navigationController?.popViewController(animated: true)
            break
        case .booking:
            self.navigationController?.popViewController(animated: true)
            break
            
        case .cart:
            let storyboard =  UIStoryboard(name: "Main", bundle: nil)
            let tabBar =  storyboard.instantiateViewController(identifier: "cartNav") as! UINavigationController
            if let sceneDelegate = UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate{
                sceneDelegate.window?.rootViewController = tabBar
            break
        }
    
        }

    }
}
extension PaymentVC : UITableViewDelegate,UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return imgArr.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! PaymentTableCell
        cell.imgPayment.image = imgArr[indexPath.row]
        cell.payThrough.text = payment[indexPath.row]
        cell.payDetails.text = paydetails[indexPath.row]
        if selectedIndex == indexPath {
                   cell.accessoryType = .checkmark
               } else {
                   cell.accessoryType = .none
               }
        return cell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        
    return "Choose Payment Method"
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
          if selectedIndex == indexPath {
              selectedIndex = nil
          } else {
              selectedIndex = indexPath
          }
          tableView.reloadData()
      }
}
