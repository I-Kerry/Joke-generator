

import Foundation

protocol JokesLoading {
    func loadJokes(handler: @escaping (Result<RandomJoke, Error>) -> Void)
}

struct JokeLoader: JokesLoading {
    
    
    private let networkClient: NetworkRouting
    
    init(networkClient: NetworkRouting = NetworkClient()) {
        self.networkClient = networkClient
    }
    
    private var jokeUrl: URL {
        guard let url = URL(string: "https://official-joke-api.appspot.com/jokes/random") else { preconditionFailure("Unable to construct jokeUrl")}
        return url
    }
    
    func loadJokes(handler: @escaping (Result<RandomJoke, Error>) -> Void) {
        
        networkClient.fetch(url: jokeUrl) { result in
            switch result {
            case .success(let data):
                do {
                    let joke = try JSONDecoder().decode(RandomJoke.self, from: data)
                    handler(.success(joke))
                }
                catch {
                    handler(.failure(error))
                }
            case .failure(let error):
                handler(.failure(error))
            }
        }
    }
}
