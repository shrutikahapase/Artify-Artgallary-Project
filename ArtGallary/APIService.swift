
import Foundation
class ApiService {
    static let shared = ApiService()
    private init () {}
    var apiArr :[Result] = []
    var gallryArr : [GallaryEvent] = []
    var trendArr : [Artwork] = []
  
    var cartData: [CartItem] = []
 
    func getData(completion : @escaping () -> ()){
        let str = "https://backend-u7r8.onrender.com/art/event/get-event"
  
            guard let url = URL(string:str ) else { return }
            URLSession.shared.dataTask(with: url) { data, datarResponse, error in
                if error == nil {
                    if let data = data {
                        do{
                         let response = try JSONDecoder().decode(Welcome.self, from: data)
                            self.apiArr = response.result
                            DispatchQueue.main.async {
                              completion ()
                            }
                        }catch let error {
                            print(error.localizedDescription)
                        }
                    }
                } else{
                    print(error!.localizedDescription)
                }
            }.resume()
        }
   
    
    func getgalrydata(completion : @escaping () -> ()){
//        let str = "https://backend-u7r8.onrender.com/art/event/get-event"
       let str = "https://backend-u7r8.onrender.com/art/gallery/get-gallery"
            guard let url = URL(string:str ) else { return }
            URLSession.shared.dataTask(with: url) { data, datarResponse, error in

                if error == nil {
                    if let data = data {
                        do{
                         let response = try JSONDecoder().decode([GallaryEvent].self, from: data)
//                            self.apiArr = response.result
                            self.gallryArr = response
                            DispatchQueue.main.async {
                              completion ()
                            }
                        }catch let error {
                            print(error.localizedDescription)
                        }
                    }
                } else{
                    print(error!.localizedDescription)
                }
            }.resume()
        }
    
    
    //TRending Event
    func getTrendingEventData (completion : @escaping () -> ()){
        let str = "https://backend-u7r8.onrender.com/art/artwork/get-artwork"
             guard let url = URL(string:str ) else { return }
             URLSession.shared.dataTask(with: url) { data, datarResponse, error in
                 if error == nil {
                     if let data = data {
                         do{
                          let response = try JSONDecoder().decode(TrendingEvent.self, from: data)
                             self.trendArr = response.artworks
                             DispatchQueue.main.async {
                               completion ()
                             }
                         }catch let error {
                             print(error.localizedDescription)
                         }
                     }
                 } else{
                     print(error!.localizedDescription)
                 }
             }.resume()
    }
    
     
    func adduserApi(user: NewUser) {
        guard let url = URL(string: "https://backend-u7r8.onrender.com/art/user/add-user") else{return}
        
//        let body: [String: Any] = [
//                "name": name,
//                "email": email,
//                "contact": contact,
//                "password": password
//            ]
        var urlrequest = URLRequest(url: url)
        urlrequest.httpMethod = "POST"

        do {
            let requestBody = try JSONEncoder().encode(user)
            urlrequest.httpBody = requestBody
            urlrequest.setValue("application/json", forHTTPHeaderField: "Content-type")
            
        }catch let error {
            print(error.localizedDescription)
        }
        URLSession.shared.dataTask(with: urlrequest) { data, response, error in

            guard let httpResponse = response as? HTTPURLResponse else {
                print(" No HTTP response")
                return
            }
            if error == nil {
            if httpResponse.statusCode == 200 {
                    let reponseof =  String(data: data!, encoding: .utf8)
                do {
                    let decodedResponse = try JSONDecoder().decode(AddUserResponse.self, from: data!)
                    print(" User added successfully: \(decodedResponse.user?.name)")
                    UserDefaults.standard.set(decodedResponse.user!.id, forKey: "user_Id")
//                    self.user_ID = decodedResponse.user!.id
                    print("User ID: \(decodedResponse.user?.id)")
                } catch {
                    print("JSON decoding error: \(error.localizedDescription)")
                    if let raw = String(data: data!, encoding: .utf8) {
                        print("Raw response: \(raw)")
                    }
                }
                }
            }else {
                print(error?.localizedDescription)
        }
        }.resume()
     }
    
   

//        func getCartItemAsync() async throws -> [CartItem] {
//            guard let userId = UserDefaults.standard.string(forKey: "user_Id") else {
//                throw URLError(.userAuthenticationRequired)
//            }
//
//            let url = URL(string: "https://backend-u7r8.onrender.com/art/cart/user/\(userId)")!
//
//            let (data, response) = try await URLSession.shared.data(from: url)
//
//            guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
//                throw URLError(.badServerResponse)
//            }
//
//            let decodedData = try JSONDecoder().decode(GetCartItem.self, from: data)
//            self.cartData = decodedData.items
//            return decodedData.items
//        }
    

    // Inside ApiService class
//    func getCartItem(completion: @escaping () -> Void) {
//        guard let userId = UserDefaults.standard.string(forKey: "user_Id") else {
//            print("❌ No user_id found in UserDefaults")
//            DispatchQueue.main.async {
//                completion()
//            }
//            return
//        }
//
//        let urlString = "https://backend-u7r8.onrender.com/art/cart/user/\(userId)"
//
//        guard let url = URL(string: urlString) else {
//            print("❌ Invalid URL")
//            DispatchQueue.main.async {
//                completion()
//            }
//            return
//        }
//
//        print("🌐 Fetching cart for user: \(userId)")
//
//        URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
//            if let error = error {
//                print("❌ Error fetching cart:", error.localizedDescription)
//                DispatchQueue.main.async {
//                    completion()
//                }
//                return
//            }
//
//            guard let httpResponse = response as? HTTPURLResponse else {
//                print("❌ Invalid response")
//                DispatchQueue.main.async {
//                    completion()
//                }
//                return
//            }
//
//            print("📡 Server status code: \(httpResponse.statusCode)")
//
//            guard httpResponse.statusCode == 200 else {
//                print("❌ Server returned status code:", httpResponse.statusCode)
//                DispatchQueue.main.async {
//                    completion()
//                }
//                return
//            }
//
//            guard let data = data else {
//                print("❌ No data returned")
//                DispatchQueue.main.async {
//                    completion()
//                }
//                return
//            }
//
//            do {
//                let decoded = try JSONDecoder().decode(GetCartItem.self, from: data)
//                print("✅ Decoded cart with \(decoded.items.count) items")
//
//                // Update on main thread FIRST, THEN call completion
//                DispatchQueue.main.async {
//                    self?.cartData = decoded.items
//                    print("📦 Cart data updated: \(self?.cartData.count ?? 0) items")
//
//                    // Call completion AFTER data is set
//                    completion()
//                }
//
//            } catch {
//                print("❌ Decoding error:", error.localizedDescription)
//                if let jsonString = String(data: data, encoding: .utf8) {
//                    print("📄 Raw JSON:", jsonString)
//                }
//                DispatchQueue.main.async {
//                    completion()
//                }
//            }
//        }.resume()
//    }
//    func getCartItem(completion: @escaping () -> ()) {
//        guard let user_id = UserDefaults.standard.string(forKey: "user_Id") else {
//            print("No user_id found in UserDefaults")
//            return
//        }
//
//        let urlString = "https://backend-u7r8.onrender.com/art/cart/user/\(user_id)"
//        guard let url = URL(string: urlString) else { return }
//
//        URLSession.shared.dataTask(with: url) { data, response, error in
//            if let error = error {
//                print("Error fetching cart:", error.localizedDescription)
//                return
//            }
//
//            guard let httpResponse = response as? HTTPURLResponse else {
//                print("Invalid response")
//                return
//            }
//
//            guard httpResponse.statusCode == 200 else {
//                print("Server returned status code:", httpResponse.statusCode)
//                return
//            }
//
//            guard let data = data else {
//                print("No data returned")
//                return
//            }
//
//            do {
//                let decoded = try JSONDecoder().decode(GetCartItem.self, from: data)
////                ApiService.shared.cartData = decoded.items
//////              ApiService.shared.totalAmount = decoded.totalAmount
////                DispatchQueue.main.async {
////                    completion()
////                }
//                DispatchQueue.main.async {
//                               ApiService.shared.cartData = decoded.items
//                               completion()
//                           }
//            } catch {
//                print("Decoding error:", error.localizedDescription)
//            }
//        }.resume()
//    }

    func getCartItem(completion: @escaping (GetCartItem) -> Void) {
        guard let user_id = UserDefaults.standard.string(forKey: "user_Id") else{
            print(" No user_id found in UserDefaults")
              return
        }
        let str = "https://backend-u7r8.onrender.com/art/cart/user/\(user_id)"
             guard let url = URL(string:str ) else { return }
             URLSession.shared.dataTask(with: url) { data, datarResponse, error in
                 let response = datarResponse as! HTTPURLResponse

                 if error == nil {
                     if let data = data {
                         if response.statusCode == 200 {
                             do{
                                 let decoded = try JSONDecoder().decode(GetCartItem.self, from: data)
                                              print(decoded)
                                 ApiService.shared.cartData = decoded.items

                                              DispatchQueue.main.async {
                                                  completion(decoded)
                                              }
                            }catch let error {
                                print(error.localizedDescription)
                            }}else {
                                print(response.statusCode)
                            }

                     }
                 } else{
                     print(error!.localizedDescription)
                 }
             }.resume()
    }
    func deleteCartItem(userId: String, artworkId: String, completion: @escaping (Bool) -> Void) {
        
        let urlString = "https://backend-u7r8.onrender.com/art/cart/user/\(userId)/item/\(artworkId)"
        guard let url = URL(string: urlString) else {
            completion(false)
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        URLSession.shared.dataTask(with: request) { data, response, error in
            
            if let error = error {
                print("❌ Delete Error:", error.localizedDescription)
                completion(false)
                return
            }
            
            guard let http = response as? HTTPURLResponse else {
                completion(false)
                return
            }
            
            print("DELETE Status Code:", http.statusCode)
            
            if http.statusCode == 200 {
                completion(true)
            } else {
                completion(false)
            }
            
        }.resume()
    }
    
    func clearCartItems(userid: String, completion: @escaping () -> Void) {
        guard let url = URL(string: "https://backend-u7r8.onrender.com/art/cart/user/clear/\(userid)") else {
            print("Invalid URL")
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"      // <-- DELETE API
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")

        URLSession.shared.dataTask(with: request) { data, response, error in

            if let error = error {
                print("Clear cart error:", error.localizedDescription)
                return
            }

            if let httpResponse = response as? HTTPURLResponse {
                print("DELETE status:", httpResponse.statusCode)
            }

            if let data = data {
                if let json = try? JSONSerialization.jsonObject(with: data) {
                    print("Clear Cart Response:", json)
                }
            }

            DispatchQueue.main.async {
                completion()
            }

        }.resume()  
    }

}


