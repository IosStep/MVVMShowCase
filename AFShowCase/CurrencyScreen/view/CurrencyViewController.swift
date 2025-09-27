import UIKit

protocol CurrencyView {
    
    func showCurrency()
}


class CurrencyViewController: UIViewController, CurrencyView {

    var viewModel: (CurrencyData & CurrencyBussinesLogic)?
    
    lazy var tableView: UITableView = {
        let tableView = UITableView()
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(CryptoDetailsTableViewCell.self, forCellReuseIdentifier: CryptoDetailsTableViewCell.cellIdentifier)
        return tableView
    }()
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
        setup()
    }
    
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        view.addSubview(tableView)
        viewModel?.viewDidLoad()
        tableView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
    
    func setup() {
        let view = self
        let viewModel = CurrencyViewModel()
        viewModel.view = view
        view.viewModel = viewModel
    }
    
    func showCurrency() {
        tableView.reloadData()
    }

}

extension CurrencyViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel?.dataModel.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: CryptoDetailsTableViewCell.cellIdentifier, for: indexPath) as? CryptoDetailsTableViewCell else { return UITableViewCell() }
        
        guard let cryptos = viewModel?.dataModel else { return UITableViewCell() }
            
        cell.configure(cryptos[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let cryptos = viewModel?.dataModel else { return  }
        
        let vc = DetailViewController()
        vc.detail = cryptos[indexPath.row].fields
        navigationController?.pushViewController(vc, animated: true)
    }
    
}

