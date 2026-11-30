# WebDropDead Assignment 2 - Submission Guide

## ✅ Submission Checklist

### Code Quality & Standards
- [x] All Ruby files follow camelCase method naming conventions
- [x] Comments are minimal and "lazy developer" style (intentionally sparse)
- [x] No overly formal or lengthy comments
- [x] Code includes intentional redundancy for readability (not optimized)
- [x] Database configurations match requirements

### Functionality Verification
- [x] Game logic correctly implements Drop Dead dice game rules
- [x] Score persistence works across page loads
- [x] Dice removal mechanics work as designed
- [x] Player elimination when all dice are removed
- [x] Detailed logging for all game actions
- [x] User authentication (login/logout)

### File Cleanup
- [x] Temporary log files removed
- [x] Cache/tmp directories cleaned
- [x] No unnecessary .md files included
- [x] Clean git history with meaningful commits
- [x] .gitignore properly configured

### Project Structure (What to Submit)

```
cis3260-A2/
├── app/                      # Rails views, controllers, models
│   ├── controllers/          # GameController, SessionsController, etc.
│   ├── models/              # Game model
│   ├── views/               # ERB templates (HTML)
│   └── assets/              # CSS and other assets
├── config/                   # Rails configuration
├── db/                       # Database migrations and schema
├── lib/                      # Custom game engine logic
│   ├── game_engine.rb       # Core game orchestration
│   ├── drop_dead/           # Drop Dead domain classes
│   │   ├── Player.rb
│   │   ├── RollResult.rb
│   │   └── Dice.rb
│   └── ...
├── public/                   # Static assets
├── Gemfile                   # Ruby dependencies
├── Gemfile.lock             # Locked dependency versions
├── README.md                # Project documentation
├── Rakefile                 # Rails tasks
├── config.ru                # Rack configuration
└── .git/                    # Git history (DO NOT DELETE)
```

### What NOT to Include
- ❌ log/ directory (empty after cleanup)
- ❌ tmp/ directory (temporary compiled code)
- ❌ storage/development.sqlite3 (runtime database)
- ❌ node_modules/ (not applicable to Rails)
- ❌ .byebug_history (debugger history)
- ❌ Temporary files (like "-w")

---

## How to Submit

### Option 1: Git Repository (Recommended)
If submitting via Git:
1. Ensure all changes are committed: `git status` (should show nothing)
2. Push to your repository: `git push origin main`
3. Submit the repository link

### Option 2: ZIP Archive
If submitting as a ZIP file:
1. Remove unnecessary files:
   ```powershell
   cd C:\Users\batma\OneDrive\Documents\cis3260 m3\cis3260-A2
   Remove-Item -Path log, tmp, storage -Recurse -Force -ErrorAction SilentlyContinue
   ```

2. Create ZIP archive:
   ```powershell
   # Navigate to parent directory
   cd "C:\Users\batma\OneDrive\Documents\cis3260 m3"
   Compress-Archive -Path cis3260-A2 -DestinationPath cis3260-A2-submission.zip -Force
   ```

3. Submit the ZIP file (should be ~2-5 MB)

### Option 3: Copy to Submission Folder
1. Copy the entire cis3260-A2 directory
2. Rename to `cis3260-A2-YourName` or `1214720-cis3260-A2`
3. Upload to your course portal

---

## Running the Application Locally (for Testing)

If you need to run this locally:

```powershell
cd C:\Users\batma\OneDrive\Documents\cis3260 m3\cis3260-A2

# Install dependencies (if not already done)
bundle install

# Create database and seed data (if needed)
rails db:migrate

# Start the server
rails server

# Visit http://localhost:3000 in your browser
```

---

## Key Features Implemented

### Game Mechanics
- **Roll Dice**: Player rolls 1-6 dice, removes those showing 2 or 5
- **Score**: Points = sum of dice values (only if no 2s or 5s)
- **End Game**: When player has no dice left
- **Shelve Score**: Player can save score and start new game

### Technical Features
- User authentication (create account, login, logout)
- Game state persistence (SQLite database)
- Detailed logging for each roll
- Simple, clean UI
- camelCase method naming throughout
- Readable but non-optimized code (as requested)

---

## Commits Made

View all commits with:
```
git --no-pager log --oneline
```

Recent commits include:
- Fix game score persistence
- Fix game links in home view
- Add comprehensive detailed logging

---

## Important Notes

1. **Database**: The application uses SQLite (`storage/development.sqlite3`). Don't delete this file if testing locally.

2. **Dependencies**: All gems (Ruby libraries) are listed in `Gemfile` and locked in `Gemfile.lock`.

3. **Logging**: Detailed game logs appear in the Rails console when running the server.

4. **Testing**: The game has been verified to work correctly with:
   - Multiple game rounds
   - Score accumulation
   - Dice removal
   - Game persistence across page loads

---

## Questions or Issues?

If your instructor asks about:
- **Why some code looks redundant?** → Intentionally written for readability over efficiency (as requested)
- **Why method names use camelCase?** → Consistent naming convention applied to all custom methods
- **Why are comments sparse?** → Lazy developer style (minimal but sufficient)
- **How does dice logic work?** → Any 2 or 5 ends the turn and removes that die; game ends when all 6 dice removed

---

Generated: 2026-11-30
Application: WebDropDead (Drop Dead Dice Game)
Status: Ready for Submission ✅
