

import UIKit

class ViewController: UIViewController, JokeDelegate {
    
    @IBOutlet weak var refreshButton: UIButton!
    
    @IBOutlet weak var punchlineButton: UIButton!
    
    @IBOutlet weak var IDNumber: UILabel!
    
    @IBOutlet weak var jokeType: UILabel!
    
    @IBOutlet weak var jokeSetup: UILabel!
    
    @IBOutlet weak var jokeIdView: UIView!

    @IBOutlet weak var typeView: UIView!
    
    @IBOutlet weak var setupView: UIView!
    
    var randomJoke: RandomJoke?
    
    var jokeService: JokeService!
        
    var currentJoke: String = ""
    
    var delegate: JokeDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        restyling(view: jokeIdView)
        restyling(view: typeView)
        restyling(view: setupView)
        restyling(view: refreshButton)
        restyling(view: punchlineButton)
        
        jokeService = JokeService(delegate: self, jokeLoader: JokeLoader())
        
        jokeService.loadJoke()
        
        delegate?.didLoadDataFromServer()
    }
    
    @IBAction func pressRefresh(_ sender: Any) {
        jokeService.loadJoke()
    }
    
    @IBAction func showPunchline(_ sender: Any) {
        
        let alert = UIAlertController(title: "Punchline", message: currentJoke, preferredStyle: .alert)
        let action = UIAlertAction(title: "Ok", style: .default) { [weak self] _ in guard let self else { return }
        }
        
        alert.addAction(action)
        
        self.present(alert, animated: true, completion: nil)
    }
    
    
    func didLoadDataFromServer() {
        jokeService.showJoke()
    }
    
    func didFailToLoadData(with error: any Error) {
        let message = error.localizedDescription
        showNetworkError(message: message)
    }
    
    func didRecieveJoke(joke: JokeViewModel) {
        IDNumber.text = "\(joke.jokeId)"
        jokeType.text = joke.type
        jokeSetup.text = joke.setup
        currentJoke = joke.punchline
    }
    
    func showNetworkError(message: String) {
        let model = AlertModel(
            title: "Ошибка", message: message, button: "Попробовать ещё раз") { [weak self] in guard let self else { return }
                self.jokeService.loadJoke()
            }
        AlertPresenter.show(model: model, vc: self)
    }
    
    func restyling(view: AnyObject) {
        view.layer.cornerRadius = 8
        view.layer.borderWidth = 2
        view.layer.borderColor = UIColor.black.cgColor
        view.layer.masksToBounds = true
    }
}
