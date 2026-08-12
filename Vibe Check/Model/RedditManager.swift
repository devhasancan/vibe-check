//
//  RedditManager.swift
//  Vibe Check
//
//  Created by Can 🚀 on 4.03.2026.
//

import Foundation

protocol RedditManagerDelegate {
    func didUpdatePosts(_ posts: [String])
    func didFailWithError(error: Error)
}

struct RedditManager {
    
    var delegate: RedditManagerDelegate?
    
    let redditURL = "https://www.reddit.com/search.json?limit=10&q="
    
    func fetchPosts(for brand: String) {
        if let safeBrand = brand.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) {
            let urlString = "\(redditURL)\(safeBrand)"
            performRequest(with: urlString)
        }
    }
    
    
    func performRequest(with urlString: String) {
        if let url = URL(string: urlString) {
            let session = URLSession(configuration: .default)
            let task = session.dataTask(with: url) { data, response, error in
                
                if error != nil {
                    self.delegate?.didFailWithError(error: error!)
                    return
                } else {
                    if let safeData = data {
                        if let postsArray = parseJSON(data: safeData) {
                            self.delegate?.didUpdatePosts(postsArray)
                        }
                        
                    }
                }
            }
            task.resume()
        }
    }
    
    
    func parseJSON(data: Data) -> [String]? {
        let decoder = JSONDecoder()
        
        do {
            let decodedData = try decoder.decode(RedditData.self, from: data)
            let childrenArray = decodedData.data.children
            var extractedTexts: [String] = []
            
            for child in childrenArray {
                let title = child.data.title
                let content = child.data.selftext
                let combinedText = "\(title). \(content)"
                extractedTexts.append(combinedText)
            }
            
            return extractedTexts
            
        } catch {
            print(error)
            return nil
        }
    }
    
    

}
