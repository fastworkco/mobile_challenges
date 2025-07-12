# Flutter App Challenge - Movie 

Welcome to the Movie App technical challenge! This document outlines the requirements and challenges for our upcoming pair programming session.

## 🎯 Challenge Goals

This 1-hour session is designed to observe your approach to:

* **Problem-solving:** How you break down and prioritize tasks.
* **Communication:** How effectively you verbalize your thought process and collaborate.
* **Code Quality:** Your ability to write clean, maintainable, and efficient Flutter code.
* **Decision Making:** Your rationale for choosing specific solutions and patterns.
* **Adaptability:** How you handle unexpected issues or new requirements under time pressure.
* **Documentation Review:** Your inclination to seek out and review documentation/API specs.
* **Testing:** How you verify the correctness of your changes.

**We're looking for effective collaboration and a clear understanding of your thought process throughout the session.**

---

## ⏱️ Session Structure

* **Pre-Clock:** You'll have time to ask questions and review this document before the 1-hour clock starts.
* **During Session:** We'll be pair programming. Feel free to ask questions, discuss your approach, and use online resources for reference (e.g., Flutter documentation, Stack Overflow).
* **No AI Assistance:** Please don't use AI tools or disable theses plugins(e.g., ChatGPT, Gemini Copilot) during the session.

---

## 💻 Project Setup & API Information

You'll be provided with a basic Flutter project. Here are the overview of the project structure:

```
flutter_movie_app/
├── lib/
│   ├── main.dart
│   ├── screens/
│   │   ├── movie_list_screen.dart
│   │   └── movie_detail_screen.dart
│   ├── models/
│   │   ├── movie.dart
│   │   └── movie_detail.dart
│   ├── services/
│   │   └── movie_service.dart
│   └── utils/
│       └── shared_preferences_service.dart
├── pubspec.yaml
└── README.md
```

### API Endpoints:

* **`/movies`**: Fetches a list of movies. Each movie object in this response will include `id`, `title`, `thumbnail` (a direct image URL), `rating`, and `genres`.
    * **Sample Response for `/movies`:**
        ```json
        {
          "movies": [
            {
              "id": 1,
              "title": "The Shawshank Redemption",
              "thumbnail": "[https://m.media-amazon.com/images/M/MV5BMDFkYTc0MGEtZmNhMC00ZDIzLWFmNTEtODM1ZmRlYWMwMWFmXkEyXkFqcGdeQXVyMTMxODk2OTU@._V1_.jpg](https://m.media-amazon.com/images/M/MV5BMDFkYTc0MGEtZmNhMC00ZDIzLWFmNTEtODM1ZmRlYWMwMWFmXkEyXkFqcGdeQXVyMTMxODk2OTU@._V1_.jpg)",
              "rating": 9.3,
              "genres": ["Drama"]
            },
            {
              "id": 2,
              "title": "The Godfather",
              "thumbnail": "[https://m.media-amazon.com/images/M/MV5BM2MyNjYxNmUtYTAwNi00MTYxLWJmNWYtYzZlODY3ZTk3OTFlXkEyXkFqcGdeQXVyNzkwMjQ5NzM@._V1_.jpg](https://m.media-amazon.com/images/M/MV5BM2MyNjYxNmUtYTAwNi00MTYxLWJmNWYtYzZlODY3ZTk3OTFlXkEyXkFqcGdeQXVyNzkwMjQ5NzM@._V1_.jpg)",
              "rating": 9.2,
              "genres": ["Crime", "Drama"]
            }
          ]
        }
        ```
* **`/movies/{id}`**: Fetches **more detailed information** for a specific movie.
    * **Sample Response for `/movies/{id}`:**
        ```json
        {
          "id": 5,
          "title": "Schindler's List",
          "thumbnail": "[https://m.media-amazon.com/images/M/MV5BNDE4OTMxMTctNmRhYy00NWE2LTg3YzItTk3M2UwOTU5Njg4XkEyXkFqcGdeQXVyNTUyMzE4Mzg@._V1_.jpg](https://m.media-amazon.com/images/M/MV5BNDE4OTMxMTctNmRhYy00NWE2LTg3YzItTk3M2UwOTU5Njg4XkEyXkFqcGdeQXVyNTUyMzE4Mzg@._V1_.jpg)",
          "sypnosis": "In German-occupied Poland during World War II, industrialist Oskar Schindler gradually becomes concerned for his Jewish workforce after witnessing their persecution by the Nazis.",
          "full_description": "Businessman Oskar Schindler arrives in Krakow in 1939, ready to make his fortune from World War II, which has just started. He joins the Nazi party primarily for political expediency and staffs his factory with Jewish workers for similarly pragmatic reasons. When the SS begins exterminating Jews in the Krakow ghetto, Schindler arranges to have his workers protected to keep his factory in operation, but soon realizes that he is saving innocent lives.",
          "review_rating": 8.9,
          "genres": ["Biography", "Drama", "History"],
          "casts": [
            {
              "actor_id": 121,
              "actor_name": "Liam Neeson",
              "role": "Oskar Schindler"
            },
            {
              "actor_id": 122,
              "actor_name": "Ben Kingsley",
              "role": "Itzhak Stern"
            },
            {
              "actor_id": 123,
              "actor_name": "Ralph Fiennes",
              "role": "Amon Göth"
            },
            {
              "actor_id": 124,
              "actor_name": "Caroline Goodall",
              "role": "Emilie Schindler"
            },
            {
              "actor_id": 125,
              "actor_name": "Jonathan Sagall",
              "role": "Poldek Pfefferberg"
            }
          ]
        }
        ```
---

## ✨ State Management Choice

**You're NOT expected to use `setState` for state management.** Please choose a state management solution (e.g., Provider, Riverpod, BLoC/Cubit, GetX, etc.) that you're comfortable with and can justify. You're free to add any necessary packages to the `pubspec.yaml` file.

---

## 🚀 Challenges

The following challenges are designed to be completed within the 1-hour session. 

- Integrate Movie List Screen with `/movies` endpoint to show both title and thumbnail. 
- Create a Movie Detail Screen with `/movies/{id}` endpoint. The minimum requirement is to display **title**, **thumbnail**, **sypnosis**, and **review\_rating**. Displaying `full_description`, `genres`, and `casts` is considered a bonus.
- Handling errors and loading state for both Movie List and Movie Detail Screen. 
- ** Bonus ** Implement a favorite toggle for movie list items. This should persist locally and be loaded when the app starts.
- ** Bonus ** Create Search functionality for movie list items. It should be able to filter with title.

---

