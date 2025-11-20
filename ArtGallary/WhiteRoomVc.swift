//
//  WhiteRoomVc.swift
//  ArtGallary
//
//  Created by User on 25/10/25.
//

import UIKit

class WhiteRoomVc: UIViewController {
    
    @IBOutlet weak var wallImg: UIImageView!
    //    let arr : [String] = ["Shruti","shruti","Shruti","Shruti","shruti","Shruti"]
    var selected : [CartItem]? = []
    var imagarr : [UIImage] = []
    @IBOutlet weak var whiteRoomImg: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(
                   red: 252/255.0,
                   green: 252/255.0,
                   blue: 228/255.0,
                   alpha: 1.0
               )
   
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tabBarController?.tabBar.isHidden = true
//        
//        str = URL(string: "")
//        URLSession.shared.dataTask(with: , completionHandler: <#T##(Data?, URLResponse?, Error?) -> Void#>)
    }

}
extension WhiteRoomVc : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return selected!.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "whiteRoomCell", for: indexPath) as! WhiteRoomCV
    let   imageurl = ApiService.shared.cartData[indexPath.item].image
            let url = URL(string: imageurl)
            URLSession.shared.dataTask(with: url!) { data, response, error in
                if error == nil  {
                    if let data = data , let image = UIImage(data: data) {
                        DispatchQueue.main.async {
                            cell.CartImages.image = image
                            self.imagarr.append(image)
                            if indexPath.item == 0 {
                                self.wallImg.image = self.imagarr[indexPath.item]
                            }
                        }
                       
                    }
                }
            }.resume()
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 126 , height: 124)
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        wallImg.image = imagarr[indexPath.item]
        
    }
}
