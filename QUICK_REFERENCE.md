# 🎲 WebDropDead - Quick Reference Card

## Project Location
```
C:\Users\batma\OneDrive\Documents\cis3260 m3\WebDropDead
```

## Start Development
```bash
cd "C:\Users\batma\OneDrive\Documents\cis3260 m3\WebDropDead"
rails server
# Visit http://localhost:3000
```

## Essential Rails Commands
```bash
rails generate model User email:string password_digest:string
rails generate controller SessionsController new create destroy
rails generate scaffold
rails db:migrate
rails console
rails test
```

## Project Structure
```
app/
  ├── controllers/    # Handle requests
  ├── models/        # Data & business logic
  ├── views/         # HTML templates
  └── assets/        # CSS, JavaScript, images

config/
  ├── routes.rb      # URL routing
  └── environments/  # dev, test, production settings

db/
  ├── migrate/       # Database changes
  └── schema.rb      # Current database structure

lib/               # Place Assignment 1 code here
test/              # Automated tests
```

## Implementation Phases

### Phase 1: Sign-In (12pts)
- Create User model with email & password
- Build Sessions controller (login/logout)
- Create Sign-In page UI
- Test: Create user, login, logout

### Phase 2: Play Game (4pts)
- Create Game model
- Integrate Assignment 1 DropDead classes
- Build Games controller
- Display game state, handle moves
- Implement AutoDropDead feature

### Phase 3: Bonus (2pts)
- User profile page (1pt)
- Game history with timestamps (1pt)

## Key Files to Edit
1. `config/routes.rb` - Add URL routes
2. `app/models/user.rb` - User model logic
3. `app/models/game.rb` - Game model logic
4. `app/controllers/sessions_controller.rb` - Login/logout
5. `app/controllers/games_controller.rb` - Game moves
6. `app/views/sessions/new.html.erb` - Sign-In page
7. `app/views/games/show.html.erb` - Play Game page

## Database Basics
```bash
# Create new tables
rails generate model ModelName field:type field:type
rails db:migrate

# View schema
rails dbconsole
SELECT * FROM users;
```

## Testing Tips
```bash
# Start server
rails server -p 3000

# Test in browser
http://localhost:3000

# Debug in Rails console
rails console
User.create(email: "test@example.com", password: "password")
User.all
```

## Git Usage
```bash
git status                    # See changes
git add .                    # Stage all changes
git commit -m "Description"  # Save changes
git log                      # View history
```

## Grading Checklist
- [ ] Sign-In page works (create user & login)
- [ ] Play Game page displays game state
- [ ] Game moves work (roll, shelve, quit)
- [ ] AutoDropDead feature implemented
- [ ] Code runs on university server
- [ ] No errors in console
- [ ] Clean, well-formatted code

## Important Dates
- Assignment due: [Check Courselink]
- Server: cis3260.socs.uoguelph.ca
- Port: [From Port Number F26.pdf]

## Documentation
- Read: [SETUP_COMPLETE.md](/SETUP_COMPLETE.md) first
- Then: [DEVELOPMENT_GUIDE.md](/DEVELOPMENT_GUIDE.md) for details
- Reference: [IMPLEMENTATION_CHECKLIST.md](/IMPLEMENTATION_CHECKLIST.md) for progress

## Troubleshooting
| Problem | Solution |
|---------|----------|
| "rails: command not found" | Use `bundle exec rails` |
| Port 3000 in use | Use `rails server -p 3001` |
| Database locked | Delete db files and `rails db:create` |
| View not found | Check file name & location |
| Migrations failed | Check migration file syntax |

## Need Help?
1. Check troubleshooting section above
2. Read DEVELOPMENT_GUIDE.md
3. Review assignment PDFs
4. Use `rails console` to debug
5. Visit https://guides.rubyonrails.org

---
**Setup Status**: ✅ Complete  
**Next Step**: Implement Phase 1 (Sign-In)  
**Last Updated**: 2025
