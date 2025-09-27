import Foundation
import Alamofire

protocol CurrencyData {
    var dataModel: [ArticleRecord] { get set }
}

protocol CurrencyBussinesLogic {
    func viewDidLoad()
}


class CurrencyViewModel: CurrencyData, CurrencyBussinesLogic {
    let manager = AlamofireManager.shared
    
    var view: CurrencyView?
    var dataModel = [ArticleRecord]()
    
    func viewDidLoad() {
        manager.getRequest(url: "https://api.airtable.com/v0/apppOujbFC596ljyo/articles", parametrs: nil) { (responce: Result<ArticleResponse, AFError>) in
            switch responce {
            case .success(let success):
                self.dataModel = success.records
            case .failure(let failure):
                self.dataModel = []
            }
            self.view?.showCurrency()
        }
        
    }
    
    
}
