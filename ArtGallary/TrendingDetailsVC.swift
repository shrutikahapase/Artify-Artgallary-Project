//
//  TrendingDetailsVC.swift
//  ArtGallary
//
//  Created by User on 23/10/25.
//

import UIKit

class TrendingDetailsVC: UIViewController {

    @IBOutlet weak var style: UILabel!
    @IBOutlet weak var paintingimg: UIImageView!
    @IBOutlet weak var paintingName: UILabel!
    @IBOutlet weak var artistName: UILabel!
    @IBOutlet weak var type: UILabel!
    @IBOutlet weak var size: UILabel!
    @IBOutlet weak var medium: UILabel!
    @IBOutlet weak var price: UILabel!
    @IBOutlet weak var buynow: UIButton!
    @IBOutlet weak var aboutDetails: UILabel!
    @IBOutlet weak var addToCart: UIButton!
    var selectedartwork : Artwork?
    var artworktitle : String?
    var artworkId : String?
    var artworkIdarry : [String] = []
    var paintingkPrice : Int = 0
    var clr1  =   UIColor( red: 252/255.0,green: 252/255.0,blue: 228/255.0,alpha: 1.0
    )
    var clr2  =  UIColor(red: 159/255.0,green: 129/255.0,blue: 91/255.0,alpha: 1.0)
    
    override func viewDidLoad() {
        super.viewDidLoad()
              setupUi ()
        trendingDetails()
     
     
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        ApiService.shared.getCartItem { cart in
            let alreadyAdded = cart.items.contains { item in
                item.artwork == self.artworkId
            }

            if alreadyAdded {
                self.addToCart.isUserInteractionEnabled = false
                self.addToCart.setTitle("Added", for: .normal)
            } else {
                self.addToCart.isUserInteractionEnabled = true
                self.addToCart.setTitle("Add to Cart", for: .normal)
            }
        }
    }

//    override func viewWillAppear(_ animated: Bool) {
//        super.viewWillAppear(animated)
//        let isInCart =   ApiService.shared.cartData.contains  { items in
//            items.artwork == self.artworkId
////            print(items.artwork)
//        }
//           if  isInCart{
//                self.addToCart.isUserInteractionEnabled = false
//                self.addToCart.setTitle("Added", for: .normal)
//            } else {
//                self.addToCart.isUserInteractionEnabled = true
//                self.addToCart.setTitle("Add to Cart", for: .normal)
//            }
//    }
        
    


    func setupUi () {
        view.backgroundColor = clr1
        addToCart.backgroundColor = clr1
        addToCart.layer.cornerRadius = 15
        addToCart.layer.borderWidth = 2
        addToCart.layer.borderColor = clr2.cgColor
        self.addToCart.isUserInteractionEnabled = true
        self.addToCart.setTitle("Add to Cart", for: .normal)
        addToCart.tintColor  = clr2
        buynow.backgroundColor = clr2
        buynow.layer.cornerRadius = 15
        buynow.tintColor  = clr1
        paintingimg.layer.borderWidth = 4
        paintingimg.layer.cornerRadius = 10
        paintingimg.layer.borderColor = clr2.cgColor
        let sharebtn = UIBarButtonItem(image: UIImage(systemName: "heart"), style: .plain, target: self, action: #selector(sahreBtnTApped) )
        sharebtn.tintColor = .black
        navigationItem.rightBarButtonItem = sharebtn
        navigationController?.navigationBar.prefersLargeTitles = false
    }
    
    @objc func sahreBtnTApped (){
        navigationController?.popViewController(animated: true)
    }
    @IBAction func buyNowBtn(_ sender: UIButton) {
        let vc = storyboard?.instantiateViewController(withIdentifier: "PaymentVC") as! PaymentVC
        vc.flowSource = .trending
        vc.totalprice = paintingkPrice
        navigationController?.pushViewController(vc, animated: true)
    }
     
    @IBAction func addToCart(_ sender: UIButton) {
        print("addToCart")
            //Api  call https://backend-u7r8.onrender.com/art/cart/add
        let user_ID =  UserDefaults.standard.string(forKey: "user_Id") ?? ""
//        let artworkId = UserDefaults.standard.string(forKey: "artworkId") ?? ""
//        artworkIdarry.append(artworkId ?? "")
        let postArr : [String :Any] = ["user_id":user_ID,"artwork_id": artworkId ?? "123234"]
//        "6911d48d6b4179d36b51fd1e
        let str = "https://backend-u7r8.onrender.com/art/cart/add"
        let url = URL(string: str)
      
        var urlrequest = URLRequest(url: url!)
        urlrequest.httpMethod = "POST"
        do {
            let jsonbody = try JSONSerialization.data(withJSONObject: postArr)
            urlrequest.httpBody = jsonbody
            urlrequest.setValue("application/json", forHTTPHeaderField: "Content-type")
            
        } catch let error {
            print(error.localizedDescription)
        }
        URLSession.shared.dataTask(with: urlrequest) { data, response, error in
//        let  httpresponse = response as! HTTPURLResponse
            if let httpresponse = response as? HTTPURLResponse {
                print(httpresponse.statusCode)
                if httpresponse.statusCode == 200{
                    let reponseof =  String(data: data! , encoding: .utf8)
                   print(reponseof)
                    DispatchQueue.main.async {
                        Task {
                            do {
                                // ⬅️ REFRESH CART IMMEDIATELY AFTER ADD
                        
                                print("🔄 Cart updated after adding item:", ApiService.shared.cartData.count)

                                let alert = UIAlertController(
                                    title: "Success",
                                    message: "Added To Cart",
                                    preferredStyle: .alert
                                )
                                alert.addAction(UIAlertAction(title: "OK", style: .default))
                                self.present(alert, animated: true)

                                self.addToCart.isUserInteractionEnabled = false
                                self.addToCart.setTitle("Added", for: .normal)
                                
                            }
                            catch {
                                print("❌ Failed to refresh cart:", error)
                            }
                        }
                    }

                }else {
                    print(error?.localizedDescription)
                    print(httpresponse.statusCode)}
            }
        }.resume()
        self.addToCart.isUserInteractionEnabled = false
        self.addToCart.setTitle("Added", for: .normal)
//        let vc = storyboard?.instantiateViewController(withIdentifier: "CartViewController") as! CartViewController
//        navigationController?.pushViewController(vc, animated: true)
    }
    
    func trendingDetails() {
        guard let artwork = selectedartwork else{ return}
        artistName.text = artwork.artist.name
        type.text = artwork.type.rawValue
        size.text = artwork.size
        medium.text = artwork.medium
        price.text = "₹\(artwork.price)"
        paintingkPrice = artwork.price
        aboutDetails.text = artwork.about
        paintingName.text = artwork.title
        artworktitle = artwork.title
        style.text = artwork.style
        var str =  artwork.imageURL
        let url = URL(string: str)
        URLSession.shared.dataTask(with: url!) { data, resp, error in
            if let data = data ,let image = UIImage(data: data) {
                DispatchQueue.main.async {
                    self.paintingimg.image =  image
                }
        }
        }.resume()
    }
}
