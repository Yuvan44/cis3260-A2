# WebDropDead - Assignment 2

A Rails web application implementing a dice game with user authentication and game history tracking.

## Features

- **User Authentication**: Signup and login with bcrypt password hashing
- **Game Interface**: Interactive dice rolling game (DropDead)
- **Game History**: Track and display all previous games with scores
- **Assignment 1 Integration**: Full integration of DropDead game logic
- **Responsive UI**: Professional, mobile-friendly interface

## Requirements

- Ruby 3.4.12
- Rails 8.1.4.1
- SQLite3
- Bundler

## Setup

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Create and initialize database:
   ```bash
   rails db:create
   rails db:migrate
   ```

3. Start the server:
   ```bash
   rails server -p 3000
   ```

4. Open browser and visit: `http://localhost:3000`

## Testing

### Quick Test (2 minutes)
1. Click "Create one" to sign up
2. Enter email and password
3. Click "Create Account"
4. You'll be automatically logged in
5. Click "Start New Game"
6. Click "Roll Dice" a few times to see the game state update
7. Click "Shelve Score" to save your points
8. Click "Start New Game" and verify your previous game appears in history
9. Click Logout to test session management

### Expected Results
- Signup form validates email and password
- Login maintains session across page refreshes
- Dice roll updates game state correctly
- Shelve saves score and starts new turn
- Game history displays all previous games with dates and scores

## Project Structure

```
app/
├── controllers/     # Request handlers
│   ├── sessions_controller.rb      (login/logout)
│   ├── users_controller.rb         (signup)
│   └── games_controller.rb         (game logic)
├── models/          # Database models
│   ├── user.rb                     (authentication)
│   └── game.rb                     (game persistence)
└── views/           # HTML templates
    ├── sessions/new.html.erb       (login form)
    ├── users/new.html.erb          (signup form)
    └── games/
        ├── home.html.erb           (game list)
        └── show.html.erb           (game interface)

lib/
├── game_engine.rb                   (GameEngine wrapper)
└── drop_dead/                       (Assignment 1 code)
    ├── Die.rb, Player.rb, etc.      (game classes)
```

## Grading Rubric

| Feature | Points |
|---------|--------|
| User Signup | 4 |
| User Login | 4 |
| Game Display | 2 |
| Game Moves (Roll/Shelve/Quit) | 1 |
| Game History | 1 (bonus) |
| **Total** | **13-14** |

## Troubleshooting

- **Port 3000 already in use**: Kill the process and try again
- **Database errors**: Run `rails db:reset` to reinitialize
- **Bundle errors**: Run `bundle install`

## Author

Yuvansurya Anbu Anand  
CIS3260 - Module 3
