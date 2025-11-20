//
//  GallaryDetailsVC.swift
//  ArtGallary
//
//  Created by User on 28/10/25.
//

import UIKit

class GallaryDetailsVC: UIViewController {

    @IBOutlet weak var galleryname: UILabel!
    @IBOutlet weak var about: UILabel!
    @IBOutlet weak var ticPrice: UILabel!
    @IBOutlet weak var contact: UILabel!
    @IBOutlet weak var artisname: UILabel!
    @IBOutlet weak var date: UILabel!
    @IBOutlet weak var location: UILabel!
    @IBOutlet weak var gallaryImg: UIImageView!
    
    @IBOutlet weak var buyTicket: UIButton!
    @IBOutlet weak var startTourbtn: UIButton!
    var selected : GallaryEvent?
    var clr1  =   UIColor( red: 252/255.0,green: 252/255.0,blue: 228/255.0,alpha: 1.0
    )
    var clr2  =  UIColor(red: 159/255.0,green: 129/255.0,blue: 91/255.0,alpha: 1.0)
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(
                   red: 252/255.0,
                   green: 252/255.0,
                   blue: 228/255.0,
                   alpha: 1.0
               )
        setupUI ()
        setpDetails()
    }

    @IBAction func startTour(_ sender: UIButton) {
        let vc = storyboard?.instantiateViewController(withIdentifier: "ExploreGallaryVC") as! ExploreGallaryVC
        navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func buyTicket(_ sender: UIButton) {
        let vc = storyboard?.instantiateViewController(withIdentifier: "DateViewController") as! DateViewController
        vc.priceOFpainting = Int(ticPrice.text ?? "")
     
        navigationController?.pushViewController(vc, animated: true)
    }
    func setupUI () {
            view.backgroundColor = clr1
            startTourbtn.backgroundColor = clr1
            startTourbtn.layer.cornerRadius = 15
            startTourbtn.layer.borderWidth = 2
            startTourbtn.layer.borderColor = clr2.cgColor
            self.startTourbtn.isUserInteractionEnabled = true
            self.startTourbtn.setTitle("Start Tour", for: .normal)
            startTourbtn.tintColor  = clr2
            buyTicket.backgroundColor = clr2
            buyTicket.layer.cornerRadius = 15
            buyTicket.tintColor  = clr1
            gallaryImg.layer.borderWidth = 4
            gallaryImg.layer.cornerRadius = 10
            gallaryImg.layer.borderColor = clr2.cgColor
        
        
    }
    func setpDetails() {
        if let selectGallery = selected {
            ticPrice.text = "\(selectGallery.ticketPrice)"
            artisname.text = selectGallery.artist
            contact.text = selectGallery.contact
            date.text = selectGallery.date
            location.text = selectGallery.location
            galleryname.text = selectGallery.title
            
            let str = selectGallery.imageURL
            let url = URL(string: str)
            URLSession.shared.dataTask(with: url!) { data, response, error in
                if error == nil {
                    if let data =  data ,let image = UIImage(data: data) {
                        DispatchQueue.main.async {
                            self.gallaryImg.image = image
                        }
                    }
                }
            }.resume()
        }
    }
}
