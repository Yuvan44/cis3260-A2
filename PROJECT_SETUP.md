# WebDropDead Rails Project Setup

## Project Information
- **Application Name**: WebDropDead
- **Assignment**: CIS*3260 Assignment 2
- **Framework**: Ruby on Rails 8.1.4.1
- **Ruby Version**: 3.4.12
- **Database**: SQLite3 (default)

## Project Status
✅ Rails project created  
✅ Dependencies installed via bundle  
⏳ Awaiting Assignment 1 DropDead game classes  
⏳ Port assignment identification  
⏳ Server configuration for cis3260.socs.uoguelph.ca  

## Directory Structure
```
WebDropDead/
├── app/
│   ├── controllers/        # Request handlers
│   ├── models/            # Data models (User, Game, etc.)
│   ├── views/             # HTML/ERB templates
│   │   ├── layouts/       # Layout templates
│   │   ├── sessions/      # Sign-In page
│   │   ├── games/         # Play Game page
│   │   ├── users/         # User Page (optional)
│   │   └── game_history/  # Game History (optional)
│   └── assets/            # CSS, JS, images
├── config/
│   ├── routes.rb          # URL routing
│   ├── database.yml       # Database configuration
│   └── environments/
│       ├── development.rb # Development settings
│       └── production.rb  # Production settings
├── db/
│   ├── migrate/           # Database migrations
│   └── schema.rb          # Database schema
├── lib/                   # Custom libraries (DropDead classes)
├── test/                  # Test files
├── Gemfile               # Dependency specifications
└── config.ru             # Rack config

```

## Required Configuration Steps

### 1. Add Assignment 1 DropDead Classes
- Copy your Ruby DropDead game classes to `lib/`
- Update `config/routes.rb` to integrate game logic
- Create models that use your DropDead classes

### 2. University Server Configuration
When deploying to cis3260.socs.uoguelph.ca:
- Update `config/environments/development.rb`:
  ```ruby
  config.hosts << "cis3260.socs.uoguelph.ca"
  ```
- Use `bundle config set path vendor/bundle`
- Run command: `rails server -d -p <PORT> -b 0.0.0.0`

### 3. Database Setup
```bash
rails db:create
rails db:migrate
```

## Implementation Plan

### Phase 1: Foundation (Priority)
- [ ] Create User model with authentication
- [ ] Implement Sessions controller for Sign-In page
- [ ] Add basic styling and layout

### Phase 2: Core Game Logic
- [ ] Create Game model
- [ ] Integrate Assignment 1 DropDead classes
- [ ] Implement Games controller for Play Game page
- [ ] Display game state in views

### Phase 3: Optional Features
- [ ] User Page (bonus 1pt)
- [ ] Game History page with timestamps (bonus 1pt)
- [ ] Additional styling and UX improvements

## Getting Started

1. **Local Development**:
   ```bash
   cd WebDropDead
   rails db:create
   rails db:migrate
   rails server -p 3000
   # Visit http://localhost:3000
   ```

2. **Generate First Scaffold** (Sign-In page):
   ```bash
   rails generate scaffold User email:string password_digest:string
   rails db:migrate
   ```

## Key Requirements Checklist
- [ ] Sign-In page (create user, login, persist session)
- [ ] Play Game page (display game, make moves, track score)
- [ ] Multiple concurrent users with independent games
- [ ] Proper OO interaction with DropDead classes
- [ ] MVC pattern implementation
- [ ] Database integration for user/game persistence
- [ ] AutoDropDead game mode functionality

## Next Steps
1. Provide Assignment 1 DropDead game classes
2. Identify port assignment from Port Number F26.pdf
3. Create User and Game models
4. Implement Sign-In page
5. Implement Play Game page
6. Test on local Rails server
7. Deploy to university server

---
Created: 2025
Assignment: CIS*3260 F26 - Assignment 2
