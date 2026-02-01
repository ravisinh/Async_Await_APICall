//
//  ViewController.swift
//  AsyncAwaitAPICall
//

import UIKit
import Alamofire

class ViewController: UIViewController{

	override func viewDidLoad() {
		super.viewDidLoad()
        self.loadPosts() //Get API call
        //self.createPost() //POST API call
        
	}
    
    //Func for get post data
    func loadPosts() {
        Task {
            do {
                let posts = try await APIService.shared.fetchPosts()
                await MainActor.run {
                    // update UI here
                    print("PostData Count: \(posts.count)")
                }
            } catch {
                print("Error:", error.localizedDescription)
            }
        }
    }
    
    func createPost() {
            let request = CreatePostRequest(
                title: "Async Await Post",
                body: "This is POST API using async/await",
                userId: 1
            )
            
            Task {
                do {
                    let response = try await APIService.shared.createPost(request: request)
                    await MainActor.run {
                        // update UI
                        print(response.title)
                    }
                } catch {
                    print("Error:", error.localizedDescription)
                }
            }
        }
}

