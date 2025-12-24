

import Foundation

struct JokeViewModel {
    let jokeId: Int
    let type: String
    let setup: String
    let punchline: String
}

extension JokeViewModel {
    static func convert(model:RandomJoke) -> JokeViewModel {
        return JokeViewModel(jokeId: model.id, type: model.type, setup: model.setup, punchline: model.punchline)
    }
}
