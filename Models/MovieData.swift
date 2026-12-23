import Foundation

struct MovieData {

    static let movies: [Movie] = [

        Movie(
            id: "1",
            title: "Интерстеллар",
            year: 2014,
            genre: "Фантастика",
            duration: 169,
            rating: 8.7,
            description: "Группа исследователей отправляется через космическую червоточину в поисках нового дома для человечества.",
            director: "Кристофер Нолан",
            posterAsset: "interstellar"
        ),

        Movie(
            id: "2",
            title: "Начало",
            year: 2010,
            genre: "Фантастика",
            duration: 148,
            rating: 8.8,
            description: "Профессиональный вор проникает в сны людей, чтобы похищать их секреты.",
            director: "Кристофер Нолан",
            posterAsset: "inception"
        ),

        Movie(
            id: "3",
            title: "Дюна: Часть вторая",
            year: 2024,
            genre: "Фантастика",
            duration: 166,
            rating: 8.5,
            description: "Пол Атрейдес объединяется с фременами и продолжает свой путь к судьбе, которая изменит Вселенную.",
            director: "Дени Вильнёв",
            posterAsset: "dune"
        ),

        Movie(
            id: "4",
            title: "Оппенгеймер",
            year: 2023,
            genre: "Драма",
            duration: 180,
            rating: 8.3,
            description: "История учёного Роберта Оппенгеймера и создания первой атомной бомбы.",
            director: "Кристофер Нолан",
            posterAsset: "oppenheimer"
        ),

        Movie(
            id: "5",
            title: "Паразиты",
            year: 2019,
            genre: "Триллер",
            duration: 132,
            rating: 8.5,
            description: "Бедная семья постепенно проникает в жизнь богатого семейства.",
            director: "Пон Джун-хо",
            posterAsset: "parasite"
        ),

        Movie(
            id: "6",
            title: "Матрица",
            year: 1999,
            genre: "Фантастика",
            duration: 136,
            rating: 8.7,
            description: "Программист узнаёт, что окружающая реальность является искусственной симуляцией.",
            director: "Лана и Лилли Вачовски",
            posterAsset: "matrix"
        ),

        Movie(
            id: "7",
            title: "Зелёная миля",
            year: 1999,
            genre: "Драма",
            duration: 189,
            rating: 9.1,
            description: "Надзиратель тюрьмы знакомится с необычным заключённым, обладающим удивительным даром.",
            director: "Фрэнк Дарабонт",
            posterAsset: "green_mile"
        ),

        Movie(
            id: "8",
            title: "Грань будущего",
            year: 2014,
            genre: "Боевик",
            duration: 113,
            rating: 7.9,
            description: "Офицер оказывается во временной петле во время войны человечества с инопланетной цивилизацией.",
            director: "Даг Лайман",
            posterAsset: "edge_of_tomorrow"
        )
    ]
}