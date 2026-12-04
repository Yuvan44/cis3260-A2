# 🚀 QUICK START - Deploy WebDropDead to School Server

## 3 SIMPLE STEPS:

### **STEP 1: SSH into School Server**
```bash
ssh YOUR_STUDENT_ID@cis3260.socs.uoguelph.ca
```
(Replace YOUR_STUDENT_ID with your actual student ID, e.g., 1214720)

### **STEP 2: Run the Deployment Script**

**On Linux/Mac:**
```bash
# Clone the repo
git clone https://github.com/Yuvan44/cis3260-A2.git
cd cis3260-A2

# Run the script
bash deploy.sh YOUR_STUDENT_ID
```

**On Windows (if using Git Bash):**
```bash
git clone https://github.com/Yuvan44/cis3260-A2.git
cd cis3260-A2
bash deploy.sh YOUR_STUDENT_ID
```

### **STEP 3: Access Your App**

Your app will be live at:
```
http://cis3260.socs.uoguelph.ca:33000
```

✅ **That's it!** Your app is now deployed and running.

---

## 📝 WHAT THE SCRIPT DOES:

1. ✅ Creates a project directory
2. ✅ Clones your GitHub repository
3. ✅ Installs all gem dependencies
4. ✅ Configures Rails for the school server
5. ✅ Starts the Rails server on port 33000

---

## 🆘 If Anything Goes Wrong:

**Server won't start?**
```bash
# Check if something is using the port
lsof -i :33000

# View the logs
tail -f log/development.log

# Try restarting
pkill -f "rails server"
rails server -d -p 33000 -b 0.0.0.0
```

**Need to update code?**
```bash
git pull origin master
bundle install
pkill -f "rails server"
rails server -d -p 33000 -b 0.0.0.0
```

**Stop the server?**
```bash
pkill -f "rails server"
```

---

## 📤 SUBMISSION TO COURSELINK:

1. Create a zip of your project: `cis3260-A2-submission.zip`
2. Upload to Courselink
3. In the submission notes, add:
   ```
   Server URL: http://cis3260.socs.uoguelph.ca:33000
   Student ID: YOUR_STUDENT_ID
   ```
4. Notify the TA that your server is running and ready for grading
5. Keep the server running until grading is complete

---

**You're ready! Good luck! 🎉**
