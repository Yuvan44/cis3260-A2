# WebDropDead Implementation Checklist

## ✅ Setup Phase (Complete)
- [x] Install Ruby and Rails
- [x] Create WebDropDead Rails project
- [x] Install dependencies with bundle
- [x] Create database
- [x] Initialize git repository
- [x] Verify Rails server works

## 📋 Phase 1: Foundation (Sign-In Feature)

### Database & Models
- [ ] Create User model
  - [ ] Email field (string, unique)
  - [ ] Password digest (for bcrypt)
  - [ ] has_many :games relationship
  - [ ] Validations (email presence/uniqueness)

- [ ] Set up authentication
  - [ ] Option A: Use Devise gem
  - [ ] Option B: Manual bcrypt authentication
  - [ ] Session management

### Controllers & Routes
- [ ] Create Sessions controller
  - [ ] `new` action (show login form)
  - [ ] `create` action (process login)
  - [ ] `destroy` action (logout)

- [ ] Create Users controller
  - [ ] `new` action (show signup form)
  - [ ] `create` action (create new user)

- [ ] Update routes.rb
  - [ ] Add resources :sessions
  - [ ] Add resources :users

### Views
- [ ] Sign-In page (sessions/new.html.erb)
  - [ ] Email input
  - [ ] Password input
  - [ ] Submit button
  - [ ] Link to create new user

- [ ] Create User page (users/new.html.erb)
  - [ ] Email input
  - [ ] Password input
  - [ ] Password confirmation input
  - [ ] Submit button
  - [ ] Link back to login

- [ ] Layout and styling
  - [ ] Application layout (layouts/application.html.erb)
  - [ ] Basic CSS for forms
  - [ ] Navigation/logout link

### Testing
- [ ] Manual test user creation
- [ ] Manual test user login
- [ ] Manual test user logout
- [ ] Verify session persistence
- [ ] Test invalid credentials

## 📋 Phase 2: Core Game Logic (Play Game Feature)

### Assignment 1 Integration
- [ ] Copy DropDead classes to lib/drop_dead/
- [ ] Add lib to autoload_paths in config/application.rb
- [ ] Test loading classes in Rails console

### Game Model & Logic
- [ ] Create Game model
  - [ ] user_id (references :user)
  - [ ] score (integer)
  - [ ] current_roll (string/array for dice state)
  - [ ] status (string: 'active', 'completed', 'quit')
  - [ ] created_at / updated_at

- [ ] Game controller (games_controller.rb)
  - [ ] `show` action (display current game)
  - [ ] `create` action (start new game)
  - [ ] `update` action (make game move)
  - [ ] Helper methods for game state

- [ ] Game view (games/show.html.erb)
  - [ ] Display dice state
  - [ ] Display current score
  - [ ] Display shelved dice
  - [ ] Display available moves
  - [ ] Roll Dice button
  - [ ] Shelve dice button
  - [ ] Quit button
  - [ ] New Game button

### Game Features
- [ ] Implement roll_dice method
  - [ ] Call Assignment 1 DropDead::Die.roll or equivalent
  - [ ] Update game state with result
  - [ ] Check for game over (all dice off board)

- [ ] Implement shelve_dice method
  - [ ] Save dice points to permanent score
  - [ ] Clear temporary score
  - [ ] Update game status

- [ ] Implement quit_game method
  - [ ] Mark game as 'quit'
  - [ ] Save final score
  - [ ] Redirect to game list or new game

- [ ] AutoDropDead feature (optional but high value)
  - [ ] AI makes automatic decisions
  - [ ] Keep rolling until risk/quit decision
  - [ ] Demonstrates OO design with Strategy pattern

### Testing
- [ ] Test game creation
- [ ] Test dice rolling
- [ ] Test game state updates
- [ ] Test score calculation
- [ ] Test AutoDropDead logic
- [ ] Manual play-through of complete game

## 📋 Phase 3: Enhancements (Optional)

### Game Home Page
- [ ] Display list of user's games
- [ ] Show game status (active/completed/quit)
- [ ] Show final scores for completed games
- [ ] Link to continue active game
- [ ] Button to start new game

### User Page (Bonus 1pt)
- [ ] Display user profile
- [ ] Show total games played
- [ ] Show statistics (best score, average score, win rate)
- [ ] Link to view all past games

### Game History Page (Bonus 1pt)
- [ ] Store game records in database
- [ ] Display all past games with:
  - [ ] Game ID
  - [ ] Date/time created
  - [ ] Final score
  - [ ] Game status
  - [ ] Game duration (optional)
- [ ] Sort by date or score
- [ ] Link to replay/view details of past games
- [ ] Timestamps for all game events

### UI/UX Improvements
- [ ] Add Bootstrap or other CSS framework
- [ ] Responsive design for mobile
- [ ] Game history visualization
- [ ] Instructions page
- [ ] Error handling and user feedback

## 🚀 Server Deployment

### Pre-Deployment Checklist
- [ ] All features working locally
- [ ] No hardcoded localhost references
- [ ] Database properly seeded or migrated
- [ ] All gems bundled

### University Server Setup
- [ ] Get SSH access to cis3260.socs.uoguelph.ca
- [ ] Identify assigned port number from PDF
- [ ] Create project directory on server
- [ ] Upload code to server
- [ ] Configure config/environments/development.rb
  - [ ] Add `config.hosts << "cis3260.socs.uoguelph.ca"`
  - [ ] Add `config.hosts << "localhost:PORT"`

### Server Deployment Steps
- [ ] SSH into server
- [ ] Run `bundle config set path vendor/bundle`
- [ ] Run `bundle install`
- [ ] Run `rails db:create`
- [ ] Run `rails db:migrate`
- [ ] Start server: `rails server -d -p <PORT> -b 0.0.0.0`
- [ ] Test server is accessible: `http://cis3260.socs.uoguelph.ca:<PORT>`
- [ ] Leave server running during grading

### Post-Deployment Testing
- [ ] Access from web browser
- [ ] Test user creation
- [ ] Test user login
- [ ] Play complete game
- [ ] Test all major features

## 📝 Submission

### Courselink Submission
- [ ] Upload code to Courselink
- [ ] Include README with:
  - [ ] Setup instructions
  - [ ] How to run locally
  - [ ] How to access on server
  - [ ] Port number used
- [ ] List any special dependencies or requirements
- [ ] Include Assignment 1 DropDead code (lib/drop_dead/)

### Code Quality
- [ ] No console errors/warnings
- [ ] No hardcoded values or debug print statements
- [ ] Clean code (follows Rails conventions)
- [ ] Appropriate comments where needed
- [ ] Database queries optimized (no N+1 issues)

### Documentation
- [ ] README.md filled out
- [ ] Code comments for complex logic
- [ ] Inline documentation for controllers/models

## Grading Rubric Tracking

| Feature | Points | Status |
|---------|--------|--------|
| Sign-In: User Creation | 4 | ⬜ |
| Sign-In: Login/Logout | 4 | ⬜ |
| Play Game: Display State | 2 | ⬜ |
| Play Game: Game Moves | 1 | ⬜ |
| Play Game: AutoDropDead | 1 | ⬜ |
| **Subtotal Required** | **12** | |
| User Page (Bonus) | 1 | ⬜ |
| Game History (Bonus) | 1 | ⬜ |
| **Total Possible** | **14** | |

---

## Notes
- Save frequently to git: `git add . && git commit -m "Descriptive message"`
- Test after each major feature
- Refer to assignment PDFs for specific requirements
- Assignment 1 DropDead code is critical - ensure it's integrated properly

**Current Status**: Phase 1 Ready to Start - Awaiting Assignment 1 Code

**Next Action**: Provide Assignment 1 DropDead game classes, then begin implementing User model and authentication.
