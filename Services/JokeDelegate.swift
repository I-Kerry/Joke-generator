

import Foundation

protocol JokeDelegate: AnyObject {
    func didRecieveJoke(joke: JokeViewModel)
    func didLoadDataFromServer()
    func didFailToLoadData(with error: Error)
}
