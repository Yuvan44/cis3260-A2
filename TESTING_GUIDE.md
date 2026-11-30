# 🧪 WebDropDead - Testing Guide

## Quick Start Testing

### 1. Start the Server
```bash
cd "C:\Users\batma\OneDrive\Documents\cis3260 m3\cis3260-A2"
rails server -p 3000
```
Then visit: **http://localhost:3000**

---

## Test Scenarios

### Scenario 1: User Signup & Login
**Test**: Can create new user and login

1. You're on the login page (automatically redirected from root)
2. Click "Create one" link
3. Enter:
   - Email: `testuser@example.com`
   - Password: `password123`
   - Confirm: `password123`
4. Click "Create Account"
5. ✅ Should redirect to games home page
6. Verify "Welcome, testuser@example.com" is shown
7. Click "Logout" in top right
8. ✅ Back on login page
9. Enter email and password from step 3
10. ✅ Should login successfully

### Scenario 2: Start New Game
**Test**: Can start a new game

1. Login (from Scenario 1)
2. Click "Start New Game 🚀"
3. ✅ Should show play game page
4. Verify:
   - Game ID is shown
   - Status shows "ACTIVE"
   - Current Score shows "0"
   - Dice Remaining shows "6 / 6"
   - Player Status shows "✓ ALIVE"

### Scenario 3: Play a Game (Roll Dice)
**Test**: Can roll dice and see results

1. On play game page from Scenario 2
2. Click "🎲 Roll Dice"
3. ✅ Should see page refresh
4. Notice in browser console:
   - Game data is updated
   - Score changes
5. Repeat rolling several times
6. Expected behavior:
   - If you rolled no 2s or 5s: Score increases, stay alive
   - If you rolled 2 or 5: Some dice removed, turn still active
7. Keep rolling until all dice are removed (6 dice gone)
8. ✅ Game should show "DEAD" status

### Scenario 4: Shelve Score
**Test**: Can shelve score and end turn

1. Start new game (Scenario 2)
2. Roll once: `Click "Roll Dice"` 
3. If scored points, click "💾 Shelve Score"
4. ✅ Should redirect to games home
5. Game should show status "SHELVED"
6. Shelved score should be visible

### Scenario 5: Quit Game
**Test**: Can quit game voluntarily

1. Start new game (Scenario 2)
2. Click "❌ Quit Game"
3. ✅ Should redirect to games home
4. Game should show status "QUIT"
5. Score should be what was accumulated

### Scenario 6: Game History
**Test**: Games appear in history

1. After playing several games (Scenarios 3-5)
2. On games home page
3. ✅ All games should appear in table below:
   - Game ID
   - Status badge (ACTIVE, COMPLETED, QUIT, SHELVED)
   - Score
   - Date created
4. Click game ID or "View"/"Continue"
5. ✅ Should show game details

### Scenario 7: Multiple Users
**Test**: Each user has own games

1. Create User A (from Scenario 1):
   - Email: `usera@example.com`
   - Password: `password123`
2. Play a game, get score of ~20
3. Logout
4. Create User B:
   - Email: `userb@example.com`  
   - Password: `password123`
5. Play a game, get score of ~30
6. On games home, should only see User B's game
7. Logout
8. Login as User A
9. ✅ Should only see User A's game with score ~20

---

## Testing Checklist

### Authentication
- [ ] Can create new user account
- [ ] Can login with correct credentials
- [ ] Cannot login with wrong password
- [ ] Can logout successfully
- [ ] Session persists across page refreshes
- [ ] Logged-out users redirected to login
- [ ] Form shows validation errors

### Game Creation
- [ ] Can start new game
- [ ] Game initializes with 6 dice
- [ ] Game score starts at 0
- [ ] Game status is "ACTIVE"

### Game Play
- [ ] Roll Dice button works
- [ ] Roll result shown in notification
- [ ] Dice count decreases when 2/5 rolled
- [ ] Score increases when non-2/5 rolled
- [ ] Turn ends when all dice rolled are 2/5
- [ ] Can roll multiple times
- [ ] Player becomes DEAD when no dice left

### Game Actions
- [ ] Shelve Score button works
- [ ] Shelved score saved to database
- [ ] Quit Game button works
- [ ] Final score saved on quit
- [ ] Game status updates to shelved/quit/completed

### Game History
- [ ] Active game shown in prominent card
- [ ] All past games listed in table
- [ ] Status badges show correct status
- [ ] Scores display correctly
- [ ] Dates show correctly
- [ ] Can click game to view details

### UI/UX
- [ ] Forms display correctly
- [ ] Buttons are clickable
- [ ] Error messages show for invalid input
- [ ] Success messages show on actions
- [ ] Responsive design works (try resizing browser)
- [ ] Colors and styling look professional

### Database
- [ ] New user created in database
- [ ] New game created in database
- [ ] Game score updated on rolls
- [ ] Game status updated correctly
- [ ] Data persists across page refreshes

---

## Troubleshooting

### "Rails command not found"
```bash
# Try using bundle exec
bundle exec rails server -p 3000
```

### "Port 3000 already in use"
```bash
# Use a different port
rails server -p 3001
```

### Database errors
```bash
# Reset database
rails db:drop
rails db:create
rails db:migrate
```

### "Cant connect to localhost:3000"
```bash
# Check if server is running
# Look for "Listening on" message in terminal
# Try visiting http://127.0.0.1:3000 instead
```

### Password doesn't authenticate
- Make sure both password fields match during signup
- Password must be at least 6 characters
- Try fresh signup if issues persist

---

## Expected Results

✅ **Phase 1 (Sign-In)**: 8 points
- Sign-In page loads at http://localhost:3000
- Can create user account
- Can login/logout
- Session persists

✅ **Phase 2 (Play Game)**: 4 points  
- Can start new game
- Can roll dice and see results
- Can shelve score
- Can quit game

✅ **Game History**: 1 bonus point
- Games listed on home page
- Status and scores visible
- Dates shown

---

## Notes

- Each user has independent games
- Games are saved to database
- Scores persist across sessions
- Multiple games can be active simultaneously
- Shelved games can't be continued (by design)
- Completed/quit games are read-only

---

**Ready to Test!** 🎉

Start the server and visit http://localhost:3000
