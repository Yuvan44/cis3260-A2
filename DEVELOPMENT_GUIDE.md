# WebDropDead Development Guide

## ✅ Project Setup Complete

Your Rails project **WebDropDead** is now fully set up and ready for development!

### What's Been Done
- ✅ Rails 8.1.4.1 installed
- ✅ Project created with `rails new WebDropDead`
- ✅ All dependencies installed via `bundle install`
- ✅ Database created and migrations run
- ✅ Rails server tested and working on port 3000
- ✅ Git repository initialized

## Running the Application Locally

### Start the Development Server
```bash
cd WebDropDead
rails server -p 3000
# or simply
rails s
```

Then visit: **http://localhost:3000**

You should see the Rails welcome page, confirming everything is working.

## Next: Implement Core Features

### 1. Create User Model (Sign-In Feature)
```bash
rails generate model User email:string password_digest:string
rails db:migrate
```

Then update [app/models/user.rb](/app/models/user.rb):
```ruby
class User < ApplicationRecord
  has_secure_password
  has_many :games
  
  validates :email, presence: true, uniqueness: true
end
```

### 2. Create Game Model
```bash
rails generate model Game user:references score:integer moves:integer status:string
rails db:migrate
```

Update [app/models/game.rb](/app/models/game.rb):
```ruby
class Game < ApplicationRecord
  belongs_to :user
  
  # Reference your Assignment 1 DropDead class here
  # Initialize game state, track moves, calculate score
end
```

### 3. Set Up Authentication

Install Devise gem (or implement custom authentication):

**Option A: Using Devise (Recommended)**
```bash
bundle add devise
rails generate devise:install
rails generate devise User
rails db:migrate
```

**Option B: Manual Authentication**
Create sessions controller for custom login/logout

### 4. Implement Controllers

#### Sessions Controller (Sign-In)
```bash
rails generate controller Sessions new create destroy
```

#### Games Controller (Play Game)
```bash
rails generate controller Games show create update
```

### 5. Create Views

#### Sign-In Page
Create [app/views/sessions/new.html.erb](/app/views/sessions/new.html.erb):
- Email input field
- Password input field
- Create new user option
- Submit button

#### Play Game Page  
Create [app/views/games/show.html.erb](/app/views/games/show.html.erb):
- Display current game state (dice, score, moves)
- Action buttons (Roll Dice, Shelve, Quit)
- Game history/stats
- Create New Game button

### 6. Set Up Routing

Update [config/routes.rb](/config/routes.rb):
```ruby
Rails.application.routes.draw do
  root "games#home"
  
  resources :sessions, only: [:new, :create, :destroy]
  resources :games, only: [:show, :create, :update]
  resources :users, only: [:new, :create]
end
```

## Integrating Assignment 1 DropDead Classes

### File Structure
Place your Assignment 1 Ruby files in:
```
lib/
├── drop_dead/
│   ├── die.rb
│   ├── game.rb
│   └── ...
```

### Usage in Rails
Reference in models:
```ruby
class Game < ApplicationRecord
  def initialize_game_state
    # Create instance of your DropDead::Game class
    @drop_dead_game = DropDead::Game.new
  end
  
  def roll_dice
    # Call methods from your Assignment 1 classes
    @drop_dead_game.roll
  end
end
```

### Load Path Configuration
Add to [config/application.rb](/config/application.rb):
```ruby
config.autoload_paths += ["#{config.root}/lib"]
```

## University Server Deployment

### Prerequisites
- SSH access to cis3260.socs.uoguelph.ca
- VPN connection to university network
- Your assigned port number from Port Number F26.pdf

### Deployment Steps

1. **SSH to Server**:
   ```bash
   ssh username@cis3260.socs.uoguelph.ca
   ```

2. **Configure Bundle**:
   ```bash
   cd /home/username/WebDropDead
   bundle config set path vendor/bundle
   bundle install
   ```

3. **Update Development Configuration**:
   Edit [config/environments/development.rb](/config/environments/development.rb):
   ```ruby
   # Allow access from university server
   config.hosts << "cis3260.socs.uoguelph.ca"
   config.hosts << "localhost:PORT_NUMBER"
   ```

4. **Create/Migrate Database**:
   ```bash
   rails db:create
   rails db:migrate
   ```

5. **Start Server**:
   ```bash
   rails server -d -p <PORT_NUMBER> -b 0.0.0.0
   ```
   
   Replace `<PORT_NUMBER>` with your assigned port (e.g., 36010)

6. **Access Application**:
   ```
   http://cis3260.socs.uoguelph.ca:PORT_NUMBER
   ```

7. **Stop Server**:
   ```bash
   pkill -f "rails server"
   ```

## Testing During Development

### Unit Tests
```bash
rails test:models
```

### Integration Tests
```bash
rails test:integration
```

### Full Test Suite
```bash
rails test
```

## Grading Rubric Reference

Your implementation will be graded on:

### Sign-In Page (8 points)
- 4 pts: User creation with password
- 4 pts: User login/logout with session persistence

### Play Game Page (4 points)
- 2 pts: Display game state correctly
- 1 pt: Implement game moves (roll dice, shelve, quit)
- 1 pt: AutoDropDead feature for automated games

### Optional Features (2 points bonus)
- 1 pt: User Page (view profile, game stats)
- 1 pt: Game History (store and display past games with timestamps)

## Common Rails Commands

```bash
# Start server
rails server
rails server -p 3000

# Generate scaffolds/models/controllers
rails generate model ModelName
rails generate controller ControllerName action1 action2
rails generate scaffold User email password_digest

# Database operations
rails db:create
rails db:migrate
rails db:drop
rails db:reset

# Rails console (interactive)
rails console

# View routes
rails routes

# Lint/quality checks
rails rubocop
```

## File Structure After Implementation

```
WebDropDead/
├── app/
│   ├── controllers/
│   │   ├── application_controller.rb
│   │   ├── sessions_controller.rb      # Sign-In logic
│   │   ├── games_controller.rb         # Play Game logic
│   │   └── users_controller.rb         # User creation
│   ├── models/
│   │   ├── application_record.rb
│   │   ├── user.rb                     # User with password
│   │   └── game.rb                     # Game with DropDead integration
│   └── views/
│       ├── layouts/application.html.erb
│       ├── sessions/
│       │   └── new.html.erb            # Sign-In form
│       ├── games/
│       │   ├── show.html.erb           # Play Game page
│       │   └── home.html.erb           # Home/Game list
│       └── users/
│           └── new.html.erb            # Create User form
├── config/
│   ├── routes.rb                       # URL routing
│   └── environments/development.rb     # Dev settings
├── db/
│   ├── migrate/
│   │   ├── [timestamp]_create_users.rb
│   │   └── [timestamp]_create_games.rb
│   └── schema.rb                       # Database schema
├── lib/
│   ├── drop_dead/                      # Assignment 1 classes
│   │   ├── die.rb
│   │   └── game.rb
│   └── tasks/
├── Gemfile
└── Gemfile.lock
```

## Troubleshooting

### "rails: command not found"
- Run `bundle exec rails` instead of just `rails`
- Or add `bundle exec` to your commands

### Database locked error
- Delete [db/development.sqlite3](/db/development.sqlite3) and run `rails db:create` again

### Port already in use
- Change port: `rails server -p 3001`
- Or kill the process: `lsof -ti:3000 | xargs kill -9`

### ERB template errors
- Check syntax in .html.erb files
- Use `<%= %>` for output, `<% %>` for logic

## Questions?

Refer to:
- [Rails Guides](https://guides.rubyonrails.org)
- Assignment PDF files for specific requirements
- Project files in this repository

---
**Status**: Ready for development
**Last Updated**: 2025
**Next Step**: Provide Assignment 1 DropDead code and begin implementing User model
