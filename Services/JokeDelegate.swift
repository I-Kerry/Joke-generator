

import Foundation

protocol JokeDelegate: AnyObject {
    func didReceiveJoke(joke: JokeViewModel)
    func didLoadDataFromServer()
    func didFailToLoadData(with error: Error)
}
