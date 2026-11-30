# WebDropDead Server - Running Until Dec 4th, 2026

## ✅ SERVER STATUS: ACTIVE

**Server Details:**
- Status: ✅ RUNNING
- URL: http://127.0.0.1:3000
- Process ID: 10276
- Started: 2026-11-30 18:04:44 UTC
- Target End Date: December 4, 2026

---

## 📌 CRITICAL: WHAT YOU MUST DO

### DO's ✅
1. **Keep your computer powered ON** (at least until Dec 4th)
2. **Keep your computer connected to internet** (WiFi or Ethernet)
3. **Leave the Rails process running** (don't interrupt it)
4. **Check occasionally** that server is still responding
5. **Keep this document handy** for reference

### DON'Ts ❌
1. **DON'T restart your computer** (unless absolutely necessary)
2. **DON'T close the PowerShell/Ruby process** (the server)
3. **DON'T disable WiFi/network**
4. **DON'T unplug your computer**
5. **DON'T run disk cleanup or optimization tools** that might interfere

---

## 🔄 WHAT IF SOMETHING GOES WRONG?

### Server Stops Responding?
1. Check if your computer lost internet connection
2. Restart WiFi/network connection
3. Run the verification command below
4. If still down, restart the server (see "Restart Server" section)

### Computer Crashes?
1. Turn it back on immediately
2. Navigate to: `C:\Users\batma\OneDrive\Documents\cis3260 m3\cis3260-A2`
3. Run: `rails server -b 127.0.0.1 -p 3000`
4. Wait 10-15 seconds for startup

### Need to Restart Server?
```powershell
# 1. Stop current process
Get-Process ruby | Stop-Process -Force

# 2. Start new one
cd "C:\Users\batma\OneDrive\Documents\cis3260 m3\cis3260-A2"
rails server -b 127.0.0.1 -p 3000

# Wait 10 seconds for startup
```

---

## ✓ VERIFICATION COMMANDS

### Check if Server is Running
```powershell
Get-Process ruby -ErrorAction SilentlyContinue | Select-Object Id, Name
```
Should show: `10276 ruby` (or similar PID)

### Test Server Connection
```powershell
curl http://127.0.0.1:3000
# or
Invoke-WebRequest http://127.0.0.1:3000
```
Should return: HTTP 200 status

### View Server Logs
```powershell
cd "C:\Users\batma\OneDrive\Documents\cis3260 m3\cis3260-A2"
Get-Content log/development.log -Tail 20
```

---

## 📅 TIMELINE

| Date | Action |
|------|--------|
| Nov 30, 2026 | Server started ✅ |
| Dec 1-3, 2026 | Server running (keep powered on) |
| Dec 4, 2026 | Submission deadline |
| Dec 4, 2026 | TA begins grading (server must be accessible) |
| Dec 4-5, 2026 | Grading window (keep server running) |
| After Dec 5 | Safe to turn off server |

**Note:** Check Courselink for exact grading notification date/time

---

## 🌐 HOW YOUR TA WILL ACCESS IT

1. TA receives your submission (ZIP file + this running server notice)
2. TA connects to: http://127.0.0.1:3000
3. TA expects to see login page
4. TA creates test account
5. TA plays through game
6. TA reviews your code
7. TA submits grade

**Your responsibility:** Keep server running during this window

---

## 📝 WHAT TO DO IF TA CONTACTS YOU

**Common scenarios:**

**"I can't connect to your server"**
- Check: `curl http://127.0.0.1:3000`
- If down, restart with `rails server -b 127.0.0.1 -p 3000`
- Verify: `Get-Process ruby`

**"The database is empty"**
- Run: `rails db:migrate` to set up schema
- This is normal and expected

**"The app crashed"**
- Check logs: `Get-Content log/development.log -Tail 50`
- Restart: `rails server -b 127.0.0.1 -p 3000`

**"Can you add a feature?"**
- Too late! But you could:
  1. Stop server: `Ctrl+C` or `Get-Process ruby | Stop-Process`
  2. Make changes to code
  3. Restart: `rails server -b 127.0.0.1 -p 3000`
  4. Tell TA it's updated

---

## 🛠️ TROUBLESHOOTING

### Port 3000 Already in Use
```powershell
# Find what's using port 3000
netstat -ano | findstr :3000

# Kill that process (replace XXXX with PID)
taskkill /PID XXXX /F

# Then restart Rails
rails server -b 127.0.0.1 -p 3000
```

### Ruby/Rails Not Found
```powershell
# Verify Ruby is installed
ruby --version

# Verify Rails is installed
rails --version

# If not, install gems
cd "C:\Users\batma\OneDrive\Documents\cis3260 m3\cis3260-A2"
bundle install
```

### Database Issues
```powershell
cd "C:\Users\batma\OneDrive\Documents\cis3260 m3\cis3260-A2"

# Reset database completely
rails db:drop db:create db:migrate

# Then restart server
rails server -b 127.0.0.1 -p 3000
```

### Network Connection Lost
1. Reconnect to WiFi or Ethernet
2. Wait 30 seconds for connection to stabilize
3. Test: `ping google.com`
4. Test server: `curl http://127.0.0.1:3000`
5. If still down, restart Rails

---

## 💾 BACKUP PLAN

If your computer crashes/fails:
1. **ZIP file location:** `C:\Users\batma\OneDrive\Documents\cis3260 m3\cis3260-A2-submission.zip`
2. **Contact TA immediately:** "My computer crashed, here's the backup ZIP"
3. **New setup:** TA can extract ZIP and test locally

---

## ⏰ POWER MANAGEMENT

**Recommended Settings:**
- **Sleep:** Disabled (don't let computer sleep)
- **Hibernate:** Disabled
- **Screen timeout:** Can be normal (15-30 min)
- **Power button:** Set to "Do nothing" (prevent accidental shutdown)

**To change power settings:**
```powershell
# Disable sleep (requires admin)
powercfg /change monitor-timeout-ac 0
powercfg /change disk-timeout-ac 0
powercfg /change standby-timeout-ac 0
```

---

## 📞 CONTACTS & RESOURCES

**If you need help:**
- Check this document first
- Restart the server
- Check server logs
- Contact your instructor

**Key locations:**
- Project: `C:\Users\batma\OneDrive\Documents\cis3260 m3\cis3260-A2`
- Logs: `log/development.log`
- Database: `storage/development.sqlite3`
- Submission info: `FINAL_SUBMISSION_INSTRUCTIONS.txt`

---

## ✨ YOU'RE ALL SET!

**Current Status:**
- ✅ Server: RUNNING (PID 10276)
- ✅ Port: 3000
- ✅ URL: http://127.0.0.1:3000
- ✅ Ready for grading
- ✅ Running until Dec 4th

**Just remember:**
- Keep computer on
- Keep internet connected
- Don't stop the Rails process
- Monitor occasionally
- Contact TA if issues arise

Good luck with grading! 🎲

---

**Document Created:** 2026-11-30 18:04:44 UTC
**Server Started:** 2026-11-30 18:04:44 UTC
**Target Date:** December 4, 2026
**Status:** ✅ ACTIVE & RUNNING
