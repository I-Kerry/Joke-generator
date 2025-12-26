

import UIKit

class ViewController: UIViewController, JokeDelegate {
    
    @IBOutlet private weak var refreshButton: UIButton!
    
    @IBOutlet private weak var punchlineButton: UIButton!
    
    @IBOutlet private weak var IDNumber: UILabel!
    
    @IBOutlet private weak var jokeType: UILabel!
    
    @IBOutlet private weak var jokeSetup: UILabel!
    
    @IBOutlet private weak var jokeIdView: UIView!

    @IBOutlet private weak var typeView: UIView!
    
    @IBOutlet private weak var setupView: UIView!
    
    private var randomJoke: RandomJoke?
    
    private var jokeService: JokeService!
        
    private var currentJoke: String = ""
        
    override func viewDidLoad() {
        super.viewDidLoad()
        
        restyling(view: jokeIdView)
        restyling(view: typeView)
        restyling(view: setupView)
        restyling(view: refreshButton)
        restyling(view: punchlineButton)
        
        jokeService = JokeService(delegate: self, jokeLoader: JokeLoader())
        
        jokeService.loadJoke()
    }
    
    @IBAction private func pressRefresh(_ sender: Any) {
        jokeService.loadJoke()
    }
    
    @IBAction private func showPunchline(_ sender: Any) {
        
        let alert = UIAlertController(title: StyleConstants.Text.punchline, message: currentJoke, preferredStyle: .alert)
        let action = UIAlertAction(title: StyleConstants.Text.ok, style: .default) { [weak self] _ in guard let self else { return }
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
    
    func didReceiveJoke(joke: JokeViewModel) {
        IDNumber.text = "\(joke.jokeId)"
        jokeType.text = joke.type
        jokeSetup.text = joke.setup
        currentJoke = joke.punchline
    }
    
    private func showNetworkError(message: String) {
        let model = AlertModel(
            title: StyleConstants.Text.error, message: message, button: StyleConstants.Text.tryAgain) { [weak self] in guard let self else { return }
                self.jokeService.loadJoke()
            }
        AlertPresenter.show(model: model, vc: self)
    }
    
    private func restyling(view: AnyObject) {
        view.layer.cornerRadius = StyleConstants.cornerRadius
        view.layer.borderWidth = StyleConstants.borderWidth
        view.layer.borderColor = StyleConstants.borderColor
        view.layer.masksToBounds = true
    }
}

private enum StyleConstants {
    static let cornerRadius: CGFloat = 8
    static let borderWidth: CGFloat = 2
    static let borderColor = UIColor.black.cgColor
    
    enum Text {
        static let punchline = "Punchline"
        static let error = "Ошибка"
        static let tryAgain = "Попробовать ещё раз"
        static let ok = "OK"
    }
}
