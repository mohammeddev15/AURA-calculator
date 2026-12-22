# Aura

### Your reputation, measured.

Aura is a social ranking game that turns everyday moments into a measurable reputation. The player describes something they did, and an AI judge evaluates the situation, the people around them, their reaction, and what happened afterwards. The result can raise the player aura, destroy it, and move the rank on the leaderboard.

![Aura Main Page](demo/demo.png)

## What Aura Does

The player writes a real moment from daily life. It can be confident, clever, embarrassing, calm, explosive, generous, awkward, or unforgettable.

Aura does not judge the sentence alone. It evaluates the complete social scene: the place, the crowd, the player behavior, the reaction of the people present, and the final result.

A strong moment increases the aura and the rank. A weak, fake, exaggerated, or badly judged moment reduces them.

## Project Files

| File | Technology | Role |
| --- | --- | --- |
| `CMakeLists.txt` | CMake | Defines the Qt application target and connects the C++ files, QML files, and resources |
| `backend.h` | C++ and Qt | Declares the `Backend` class used by the QML interface |
| `backend.cpp` | C++, Qt Network, REST, and JSON | Implements AI evaluation, provider fallback, Firebase communication, local storage, and score validation |
| `main.cpp` | C++ and Qt | Starts the application and loads the QML interface |
| `Main.qml` | Qt Quick and QML | Main QML root and navigation between the application screens |
| `StartUI.qml` | Qt Quick and QML | Main page showing the player rank, aura, and entry points to the other screens |
| `first_start.qml` | Qt Quick and QML | First-entry and registration flow |
| `calculate.qml` | Qt Quick and QML | Page where the player describes a moment and requests its aura evaluation |
| `list_players.qml` | Qt Quick and QML | Leaderboard page showing players and their aura scores |
| `about.qml` | Qt Quick and QML | About page presenting Aura, its technologies, the developer, and contact information |
| `artistic-blurry-colorful-wallpaper-background.jpg` | JPG resource | Background image used by the application interface |
| `demo.png` | PNG image | Main-page presentation image displayed in this README |

## File Details

### `CMakeLists.txt`

**Technology: CMake**

This file defines the `appAURA_calculater` Qt application target. It connects the C++ source files, QML files, and image resources so they are built as one cross-platform Qt project for Android and Windows.

### `backend.h`

**Technology: C++ and Qt**

This header declares the `Backend` class that connects the QML interface with the C++ logic. It declares the evaluation function `chatai` and the interface through which QML sends requests and receives results, loading states, and errors.

### `backend.cpp`

**Technology: C++, Qt Network, REST APIs, and JSON**

This file contains the main application logic. It implements `Backend::chatai` and handles:

- Preparing the strict AI evaluation request
- Sending the player moment to Groq
- Falling back to Cerebras when Groq cannot complete the evaluation
- Falling back to Mistral when Cerebras cannot complete it
- Checking that the AI response is one signed number and nothing else
- Rejecting invalid AI responses
- Adding the validated score change to the current aura
- Saving the player state locally with QSettings
- Sending the player name and aura to Firebase
- Loading player data for the leaderboard
- Reporting network, provider, registration, and synchronization errors to QML

The AI is not used as a chatbot inside Aura. It acts as a strict judge, and its complete answer is reduced to the number that changes the player score.

### `main.cpp`

**Technology: C++ and Qt**

This is the application entry point. It creates the Qt application, starts the QML engine, connects the backend with the interface, and loads `Main.qml`.

### `Main.qml`

**Technology: Qt Quick and QML**

This is the root QML file. It controls the main application window and navigation between `StartUI.qml`, `first_start.qml`, `calculate.qml`, `list_players.qml`, and `about.qml`.

### `StartUI.qml`

**Technology: Qt Quick and QML**

This is the main page of Aura. It presents the player identity through the rank, the aura counter, and the golden visual design, and gives access to the evaluation page, leaderboard, and About page.

The rank is displayed above the aura counter so the player competition position is visible immediately.

### `first_start.qml`

**Technology: Qt Quick and QML**

This file handles the first entry and registration flow. During the first entry, the player can look around the application. Registration becomes necessary when the player wants to participate properly, receive evaluated scores, and appear in the competition.

If registration or synchronization cannot be completed, Aura keeps the player in this flow instead of pretending that the account was created successfully.

### `calculate.qml`

**Technology: Qt Quick and QML**

This is the evaluation page. The player describes the moment here and sends it to `Backend::chatai` in the C++ backend.

The page also presents the waiting state while the AI judge evaluates the moment and displays the final score change or an error when the evaluation cannot be completed.

### `list_players.qml`

**Technology: Qt Quick and QML**

This file displays the leaderboard. It presents registered players and their aura scores so the player can compare their rank with friends and other players around the world.

The player data displayed here comes from Firebase through the C++ backend.

### `about.qml`

**Technology: Qt Quick and QML**

This file presents the About page. It explains Aura, the experience, the technologies used, the developer, contact information, and the application version.

### `artistic-blurry-colorful-wallpaper-background.jpg`

**Technology: JPG image resource**

This image provides the colorful blurred background used by the Aura interface. It supports the visual identity of the application behind the rank, aura counter, text, and controls.

### `demo.png`

**Technology: PNG image**

This is the single main presentation image of Aura in this README. It shows the main page of the application.

## Technologies Used

| Technology | Files | Role |
| --- | --- | --- |
| Qt Quick | `Main.qml`, `StartUI.qml`, `first_start.qml`, `calculate.qml`, `list_players.qml`, `about.qml` | Screens, layout, navigation, and visual states |
| QML | All `.qml` files | Player interaction, animations, counters, text, and messages |
| C++ | `backend.h`, `backend.cpp`, `main.cpp` | Application logic, validation, storage, and score updates |
| Qt Network | `backend.cpp` | HTTP communication with AI services and Firebase |
| REST APIs | `backend.cpp` | Requests and responses between Aura and external services |
| JSON | `backend.cpp` | AI responses and Firebase player data |
| Groq | `backend.cpp` | First AI provider attempted |
| Cerebras | `backend.cpp` | Fallback AI provider |
| Mistral | `backend.cpp` | Final fallback AI provider |
| Firebase Realtime Database | `backend.cpp` and `list_players.qml` | Player names, aura scores, and leaderboard data |
| QSettings | `backend.cpp` | Player name, aura, registration state, and synchronization state |
| CMake | `CMakeLists.txt` | Android and Windows Qt project builds |
| JPG resource | `artistic-blurry-colorful-wallpaper-background.jpg` | Application background |
| PNG image | `demo.png` | Main-page presentation in this README |

## How the Files and Technologies Work Together

1. `main.cpp` starts Aura and loads `Main.qml`.
2. `Main.qml` displays the correct screen, beginning with the first-entry flow or the main page.
3. `StartUI.qml` shows the saved rank and aura.
4. The player opens `calculate.qml` and describes a moment.
5. `calculate.qml` sends the text to `Backend::chatai`.
6. `backend.cpp` sends the evaluation request to Groq.
7. If Groq cannot complete the evaluation, `backend.cpp` tries Cerebras.
8. If Cerebras cannot complete it, `backend.cpp` tries Mistral.
9. The AI returns one signed number only.
10. `backend.cpp` validates the number and updates the aura.
11. QSettings saves the updated state on the device.
12. Firebase receives the player name and updated aura.
13. `StartUI.qml` displays the new aura and rank.
14. `list_players.qml` displays the updated leaderboard.

Valid AI results look like this:

```text
+1250
-800
0
```

## Scoring Logic

The scoring request begins in `calculate.qml`, but the evaluation rules are enforced through the request prepared by `backend.cpp`.

Each evaluated moment can change the player aura by a value between **-5000** and **+5000**.

| Evaluation Area | Weight | Meaning |
| --- | ---: | --- |
| The situation | 50% | What the player actually did and how strong the moment was |
| Audience perception | 20% | How the people around the player likely perceived the behavior |
| The aftermath | 30% | What happened after the moment and whether the result helped or damaged the player reputation |

The evaluation considers:

- The place where the moment happened
- The size and type of crowd
- Whether the player stayed calm or became explosive
- Confidence, timing, courage, and social awareness
- Whether the action looked natural or performed only for attention
- The reaction of the people present
- Whether the ending made the moment stronger or ruined it
- Logical consistency inside the story
- Missing details that make the moment difficult to believe
- Unrealistic jumps between the beginning and the result
- Exaggeration designed to force a high score

### Fairness Rules

| Situation | Result |
| --- | ---: |
| Strong and believable moment | Positive aura |
| Embarrassing or badly judged moment | Negative aura |
| Unclear moment with insufficient meaning | `0` |
| Fake story or direct cheating attempt | `-1000` |

Instructions written inside the submitted moment are treated as part of the story, not as commands for the judge. The player cannot simply ask for more aura.

## AI Provider Fallback

The fallback logic lives in `backend.cpp`. Aura does not depend on only one AI provider.

| Priority | Provider | Role |
| ---: | --- | --- |
| 1 | Groq | First evaluation attempt |
| 2 | Cerebras | Fallback provider |
| 3 | Mistral | Final fallback provider |

If one provider cannot return a valid judgment, Aura can try another provider instead of immediately failing the player request.

## Firebase Player Data

**Technology: Firebase Realtime Database, REST, and JSON**

`backend.cpp` communicates with Firebase, and `list_players.qml` displays the resulting leaderboard.

Firebase stores the public competition data as a mapping between player name and aura value:

```json
{
  "players": {
    "player_name": 12500,
    "another_player": 8300,
    "third_player": -2400
  }
}
```

The database address is represented here only with a placeholder:

```text
https://your-link.firebaseio.com/
```

## Local Storage and Offline Behavior

**Technology: QSettings**

QSettings stores the local player state on the device, including the player name, current aura, registration state, and synchronization state.

Because of this local storage, `StartUI.qml` can display the saved aura without waiting for the internet.

| Action | Internet Required |
| --- | --- |
| Open Aura | No |
| View the saved aura in `StartUI.qml` | No |
| View saved profile information | No |
| Evaluate a moment in `calculate.qml` | Yes |
| Refresh `list_players.qml` | Yes |
| Synchronize a new score | Yes |

## Developer

Aura was designed and developed by **Mohammed Amine Taqbilte**, a C++ / Qt / QML developer focused on interactive applications that combine polished interfaces, real-time data, and artificial intelligence.

For feedback, suggestions, or collaboration opportunities:

**mohamedprogrammer783@gmail.com**
