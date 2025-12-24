

import Foundation

class JokeService: JokeProtocol {
    private var joke: RandomJoke?
    
    private var jokeLoader: JokesLoading
    
    weak var delegate: JokeDelegate?
    
    init(delegate:JokeDelegate?, jokeLoader: JokesLoading) {
        self.jokeLoader = jokeLoader
        self.delegate = delegate
    }
    
    func showJoke() {
        guard let currentJoke = self.joke else { return }
        
        let id = currentJoke.id
        
        let type = currentJoke.type
        
        let setup = currentJoke.setup
        
        let punchline = currentJoke.punchline
        
        let joke = JokeViewModel(jokeId: id, type: type, setup: setup, punchline: punchline)
        
        self.delegate?.didRecieveJoke(joke: joke)
    }
    
    func loadJoke() {
        jokeLoader.loadJokes { [weak self] result in
            DispatchQueue.main.async {
                guard let self else { return }
                switch result {
                case .success(let jokes):
                    self.joke = jokes
                    self.delegate?.didLoadDataFromServer()
                case .failure(let error):
                    self.delegate?.didFailToLoadData(with: error)
                }
            }
        }
    }
}
