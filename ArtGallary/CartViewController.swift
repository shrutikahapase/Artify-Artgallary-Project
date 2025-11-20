//
//  CartViewController.swift
//  ArtGallary
//
//  Created by User on 23/08/25.
//

import UIKit

class CartViewController: UIViewController , CartVCdelegate {


    func didTapCancle(index: Int) {
        
        guard let userId = UserDefaults.standard.string(forKey: "user_Id") else { return }

        let artworkId = ApiService.shared.cartData[index].artwork
        ApiService.shared.deleteCartItem(userId: userId, artworkId: artworkId) { success in
            DispatchQueue.main.async {

                if success {

                    // Remove from UI ONLY after backend confirms delete
                    self.reloadCartFromServer()    // always reload from server

                } else {
                    print("Failed to delete item")
                }
            }
        }
    }


//    func didTapCancle(index: Int) {
//          guard let userId = UserDefaults.standard.string(forKey: "user_Id"),
//                let cartData = ApiService.shared.cartData,
//                cartData.items.indices.contains(index) else {
//              print("❌ Invalid index or missing data")
//              return
//          }
//
//          let removedItem = cartData.items[index]
//          let artworkId = removedItem.artwork
//
//          print("🗑️ ===== DELETING ITEM =====")
//          print("   - Index: \(index)")
//          print("   - Artwork ID: \(artworkId)")
//          print("   - Item: \(removedItem.title)")
//          print("   - Current cart count: \(cartData.items.count)")
//
//          // Show loading indicator (optional)
//          // You can add a loading overlay here
//
//          // Call DELETE API FIRST
//          ApiService.shared.deleteCartItem(userId: userId, artworkId: artworkId) { success in
//              DispatchQueue.main.async {
//                  if success {
//                      print("✅ Server delete successful")
//
//                      // Now remove from local data
//                      guard ApiService.shared.cartData?.items.indices.contains(index) == true else {
//                          print("⚠️ Index out of bounds after delete")
//                          self.reloadCartFromServer()
//                          return
//                      }
//
//                      ApiService.shared.cartData?.items.remove(at: index)
//
//                      // Update UI
//                      if ApiService.shared.cartData?.items.isEmpty == true {
//                          self.collectionView.reloadData()
//                      } else {
//                          self.collectionView.deleteItems(at: [IndexPath(item: index, section: 0)])
//                      }
//
//                      // Recalculate total
//                      self.totalprice = ApiService.shared.cartData?.items.reduce(0) { $0 + $1.price } ?? 0
//
//                      print("   - New cart count: \(ApiService.shared.cartData?.items.count ?? 0)")
//                      print("   - New total: $\(self.totalprice)")
//                      print("🗑️ ===== DELETE COMPLETE =====\n")
//
//                  } else {
//                      print("❌ Server delete FAILED")
//                      print("🗑️ ===== DELETE FAILED =====\n")
//
//                      // Show error alert
//                      let alert = UIAlertController(
//                          title: "Error",
//                          message: "Failed to remove item from cart. Please try again.",
//                          preferredStyle: .alert
//                      )
//                      alert.addAction(UIAlertAction(title: "OK", style: .default))
//                      self.present(alert, animated: true)
//                  }
//              }
//          }
//      }
    
    var clr1  =   UIColor( red: 252/255.0,green: 252/255.0,blue: 228/255.0,alpha: 1.0)
    var clr2  =  UIColor(red: 159/255.0,green: 129/255.0,blue: 91/255.0,alpha: 1.0)
    
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var mediumlbl: UILabel!
    @IBOutlet weak var pricelbl: UILabel!
    @IBOutlet weak var sizelbl: UILabel!
    @IBOutlet weak var artistlbl: UILabel!
    @IBOutlet weak var nameofProduct: UILabel!
    @IBOutlet weak var paintingimg: UIImageView!
    @IBOutlet weak var buyNow: UIButton!
    @IBOutlet weak var tryIt: UIButton!
    var imageUrlarr : [String] = []
    var totalprice : Int = 0
    var totalamount :GetCartItem?
//    var cartItems: [CartItem] = []
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUi()
//        reloadCartFromServer()
        collectionView.delegate = self
        collectionView.dataSource = self
//        collectionView.reloadData()
        print("collectionView frame:", collectionView.frame)

       
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        imageUrlarr.removeAll()
        let backButton = UIBarButtonItem(
            image: UIImage(systemName: "chevron.left"),
            style: .plain,
            target: self,
            action: #selector(backButtonTapped)
        )
        backButton.tintColor  = clr2
        navigationItem.leftBarButtonItem = backButton
        navigationItem.title = "Cart"
        navigationController?.navigationBar.titleTextAttributes = [
            .foregroundColor: clr2
        ]
        DispatchQueue.main.async {
            self.collectionView.reloadData()
        }
        reloadCartFromServer()
    }




    func reloadCartFromServer() {
        ApiService.shared.getCartItem { cart in
            DispatchQueue.main.async {
                print("📦 Updated Cart Items:", cart.items.count)
                self.totalprice = cart.totalAmount
                ApiService.shared.cartData = cart.items   
                self.collectionView.reloadData()
            }
        }
    }


    @objc func backButtonTapped () {
        let storyboard =  UIStoryboard(name: "Main", bundle: nil)
        let tabBar =  storyboard.instantiateViewController(identifier: "homePage") as! UITabBarController
        if let sceneDelegate = UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate{
            sceneDelegate.window?.rootViewController = tabBar
        }
    }
    func setupUi (){
        view.backgroundColor = clr1
        tryIt.backgroundColor = clr1
        tryIt.layer.cornerRadius = 15
        tryIt.layer.borderWidth = 2
        tryIt.layer.borderColor = clr2.cgColor
        tryIt.tintColor  = clr2
        buyNow.backgroundColor = clr2
        buyNow.layer.cornerRadius = 15
        buyNow.tintColor  = clr1
        
    }
  


    @IBAction func tryItImage(_ sender: UIButton) {
        let vc = storyboard?.instantiateViewController(withIdentifier: "WhiteRoomVc") as! WhiteRoomVc
        vc.hidesBottomBarWhenPushed = true
        vc.selected = ApiService.shared.cartData
        navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func buyNow(_ sender: UIButton) {
        let vc = storyboard?.instantiateViewController(withIdentifier: "PaymentVC") as! PaymentVC
        vc.hidesBottomBarWhenPushed = true
        vc.flowSource = .cart
        vc.totalprice = self.totalprice
        navigationController?.pushViewController(vc, animated: true)
    }
}
extension CartViewController : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        let count = ApiService.shared.cartData.count
//               print("📊 numberOfItemsInSection called: \(count) items")
        print("📊 Count: \(count)")
            print("📐 Frame: \(collectionView.frame)")
            print("📐 Bounds: \(collectionView.bounds)")
            print("📐 Content Size: \(collectionView.contentSize)")
   
               return count
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
     let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cartCell" , for: indexPath) as! CartCV
             cell.layer.borderWidth = 1
             cell.layer.borderColor = clr2.cgColor
             cell.layer.cornerRadius = 5
//
         print("enter in cellforrowat")
        let item = ApiService.shared.cartData[indexPath.item]
//             cell.nameOfPaint.text = item.title
//             cell.artistName.text = item.artist
//             cell.medium.text = item.medium
//             cell.sizePaint.text = item.size
//             cell.priceOfPainting.text = "₹\(item.price)"
//             cell.index = indexPath.item
//             cell.delegate = self
//             guard let cart = ApiService.shared.cartData else {
//                 print("❌ Cart data is nil")
//                 return UICollectionViewCell()
//             }
//             let item = cart[indexPath.item]
             cell.artistName.text = item.artist
             cell.priceOfPainting.text = "$\(item.price)"
             cell.sizePaint.text = item.size
             cell.medium.text = item.medium
             cell.nameOfPaint.text = item.title
             cell.delegate = self
//             cell.index = indexPath.item
        if let url = URL(string: item.image) {
                URLSession.shared.dataTask(with: url) { data, _, _ in
                    if let data = data {
                        DispatchQueue.main.async {
                            cell.imagePaint.image = UIImage(data: data)
                        }
                    }
                }.resume()
            }

             return cell
    }
//    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
//        return CGSize(width: 372, height: 141)
//    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.bounds.width - 32 // 16pt padding on each side
        print("📏 Returning size: width=\(width), height=141")
        return CGSize(width: width, height: 141)
    }

    // Add these methods to set proper insets
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
}
//func didTapCancel(at index: Int) {
//        deleteCartItem(at: index)
//    }
