# 🏫 WebDropDead - School Server Deployment Guide

## **IMPORTANT: Deploy to cis3260.socs.uoguelph.ca (NOT Render/Railway/Vercel)**

Based on the official CIS3260 assignment instructions, your Rails app MUST run on the **UofG Computer Science department server**, not cloud platforms.

---

## ✅ Your App is Ready to Deploy!

All the code is committed to GitHub. Now you just need to:
1. SSH into the school server
2. Clone your GitHub repo
3. Run the Rails server on the school server
4. Submit the link in Courselink

---

## 🚀 Step-by-Step Deployment to School Server

### **STEP 1: Connect to the School Server via SSH**

```bash
# Make sure you're on the UofG VPN first (see CCS to set up)
# Then SSH into the server:
ssh YOUR_STUDENT_ID@cis3260.socs.uoguelph.ca
```

### **STEP 2: Create a Directory for Your Project**

```bash
# Create a directory for your Rails apps
mkdir my_rails_projects
cd my_rails_projects
```

### **STEP 3: Clone Your GitHub Repository**

```bash
# Clone your WebDropDead code from GitHub
git clone https://github.com/Yuvan44/cis3260-A2.git
cd cis3260-A2
```

### **STEP 4: Set Up the Rails Environment**

```bash
# Configure bundler to use vendor/bundle
bundle config set --local path 'vendor/bundle'

# Install all gems (may take a few minutes)
bundle install

# If the above commands take too long, try:
bundle install --jobs 4

# Install JavaScript dependencies
bundle add jsbundling-rails
rails javascript:install:webpack
```

### **STEP 5: Configure the Server**

Edit `config/environments/development.rb` and add this line near the end:

```ruby
Rails.application.configure do
  # ... existing config ...
  config.hosts << "cis3260.socs.uoguelph.ca"
end
```

### **STEP 6: Run the Rails Server**

```bash
# Run the server in the background on port 33000
rails server -d -p 33000 -b 0.0.0.0

# You should see output like:
# => Rails 8.1.4 application starting in development https://...
# => Run `rails server --help` for more startup options
# Puma initial startup complete
```

### **STEP 7: Check if the Server is Running**

```bash
# List processes to see if Rails is running
ps aux | grep rails

# If running, you should see something like:
# YOUR_ID ... rails server -d -p 33000 -b 0.0.0.0
```

### **STEP 8: Access Your App**

Open your browser and visit:
```
http://cis3260.socs.uoguelph.ca:33000
```

You should see the WebDropDead login page! ✅

---

## 🔧 Useful Commands on the School Server

### **Stop the Rails Server**

```bash
# Kill the Rails process
ps aux | grep rails
kill -9 PID_NUMBER  # Replace PID_NUMBER with the process ID

# Or use pkill
pkill -f "rails server"
```

### **Restart the Rails Server**

```bash
# Kill the old server
pkill -f "rails server"

# Then restart
rails server -d -p 33000 -b 0.0.0.0
```

### **View Server Logs**

```bash
# Check log file
tail -f log/development.log

# Press Ctrl+C to stop viewing logs
```

### **If you make code changes**

```bash
# From your project directory
git pull origin master     # Pull latest changes
bundle install             # Install any new gems
pkill -f "rails server"   # Kill old server
rails server -d -p 33000 -b 0.0.0.0  # Start new server
```

---

## 📝 What to Submit to Courselink

1. **Source Code Zip File**
   - Create: `cis3260-A2-submission.zip`
   - Include: All your Rails files and code
   
2. **In the Submission Notes, include:**
   ```
   Server Address: http://cis3260.socs.uoguelph.ca:33000
   
   Instructions for TA:
   - The Rails server is running on the school server
   - Access the app at the above URL
   - Make sure you're on the UofG VPN
   - If the server is down, SSH to cis3260.socs.uoguelph.ca
     and run: rails server -d -p 33000 -b 0.0.0.0
   ```

---

## ⚠️ Important Notes

### **Port Number**
- **Use port 33000** (or check your assigned port in the Port Number document)
- This port is specifically allocated for your project

### **Keep VPN Running**
- You must be connected to the UofG VPN to access the server
- The TA will also need to be on the VPN to grade

### **Keep Server Running Until Grading is Complete**
- Once you submit to Courselink, tell the TA your server is running
- The TA will test your app while it's live
- Keep it running until they confirm grading is done

### **If You Need to Update Code**
- Make changes locally
- Push to GitHub: `git push origin master`
- SSH to school server
- Pull changes: `git pull origin master`
- Restart server: `pkill -f "rails server"` then `rails server -d -p 33000 -b 0.0.0.0`

---

## 🆘 Troubleshooting

### **"Connection refused" error**
- Check if Rails server is running: `ps aux | grep rails`
- If not running, start it: `rails server -d -p 33000 -b 0.0.0.0`
- Make sure you're on the UofG VPN

### **"Port already in use"**
```bash
# Find what's using port 33000
lsof -i :33000

# Kill the process
kill -9 PID_NUMBER
```

### **Gems won't install**
```bash
# Try with network settings
bundle install --retry 5

# Or install without updating lockfile
bundle install --no-update
```

### **JavaScript errors after updating**
```bash
rails javascript:install:webpack
rails assets:precompile
```

---

## ✨ What's Already Done

✅ Code pushed to GitHub (Yuvan44/cis3260-A2)
✅ Gemfile configured for Rails 8
✅ SQLite database setup
✅ All routes and controllers ready
✅ Login/signup system working
✅ Game logic implemented
✅ Views styled and simplified

---

## 🎯 Final Checklist Before Submission

- [ ] Code is pushed to GitHub
- [ ] I can SSH to cis3260.socs.uoguelph.ca
- [ ] Rails server is running on port 33000
- [ ] I can access http://cis3260.socs.uoguelph.ca:33000 in my browser
- [ ] Login page loads correctly
- [ ] I can sign up and play a game
- [ ] I've submitted the zip file to Courselink
- [ ] I've noted the server URL in Courselink submission
- [ ] Server will stay running until grading is complete

---

**You're ready to submit! 🚀**

Generated: 2026-12-04
Assignment: CIS3260 Assignment 2 - WebDropDead
Deployment: School Server (cis3260.socs.uoguelph.ca)
