# 🚀 Deploy WebDropDead to Railway.app (FREE)

## Why Railway Instead of Keeping Laptop On?

✅ **Railway.app Benefits:**
- Server runs 24/7 on their servers (not your laptop)
- You can close your laptop anytime
- Free tier is perfect for this assignment
- Automatic deployment from Git
- Works until Dec 4th and beyond
- No configuration needed

---

## ⚡ QUICKSTART (5 minutes)

### Step 1: Create Railway Account
1. Go to: **https://railway.app**
2. Click **"Start a New Project"**
3. Sign up with GitHub (or email)
   - If you don't have GitHub, create free account first at github.com

### Step 2: Push Your Code to GitHub
```powershell
cd C:\Users\batma\OneDrive\Documents\cis3260 m3\cis3260-A2

# Add GitHub remote (replace YOUR_USERNAME with your GitHub username)
git remote add github https://github.com/YOUR_USERNAME/cis3260-A2.git

# Or if remote already exists:
git remote set-url origin https://github.com/YOUR_USERNAME/cis3260-A2.git

# Push to GitHub
git push -u origin master
```

### Step 3: Deploy on Railway
1. In Railway dashboard, click **"New Project"**
2. Select **"Deploy from GitHub"**
3. Select your **cis3260-A2** repository
4. Railway automatically:
   - Detects it's a Rails app
   - Sets up database
   - Builds and deploys
5. Wait 2-3 minutes for deployment to finish

### Step 4: Get Your Public URL
- After deployment, Railway shows your app URL
- Example: `https://cis3260-a2-production.up.railway.app`
- This is your new server address!

### Step 5: Update Submission
Before uploading to Courselink, add a note:
```
Server is hosted at: https://cis3260-a2-production.up.railway.app
(Replace with YOUR actual Railway URL)

No local setup needed - just visit the URL to test!
```

---

## 📝 STEP-BY-STEP WITH SCREENSHOTS

### 1️⃣ Sign Up for Railway
- Go to railway.app
- Click "Start a New Project"
- Click "Deploy from GitHub" or "Sign up with GitHub"

### 2️⃣ Connect GitHub
- Authorize Railway to access your GitHub
- Select the repository containing your code

### 3️⃣ Select Environment Variables
- Railway will ask for environment variables
- For Rails, it auto-configures most things
- Leave defaults, click "Deploy"

### 4️⃣ Wait for Deployment
- Takes 1-3 minutes
- Shows build logs in real-time
- You'll see "✓ Deploy successful" when done

### 5️⃣ Copy Your URL
- Your app gets a public URL
- Copy this down
- Share with your TA

---

## 🔧 TECHNICAL SETUP (If Needed)

### Procfile (Add to project root if not exist)
```
web: bundle exec rails server -p $PORT
```

### Add to Gemfile (if not already there)
```ruby
gem 'pg', '~> 1.1'  # PostgreSQL (Railway's default)
```

Then run:
```powershell
bundle install
git add Gemfile Gemfile.lock
git commit -m "Add PostgreSQL support for production"
git push
```

---

## ✅ WHAT YOUR TA WILL DO

1. Receive your submission with Railway URL
2. Click the link in their browser
3. See your app running live
4. Test all features
5. Grade your code

**No need to have your laptop running!**

---

## 🆘 TROUBLESHOOTING

### "Build Failed"
- Check Railway's build logs
- Usually missing Gemfile dependencies
- Run `bundle install` locally, commit, and push again

### "Database Error"
- Railway automatically creates PostgreSQL database
- Run migrations automatically on deploy
- Or manually: Check Railway dashboard for database URL

### "Can't Access URL"
- Wait 5 minutes - deployment can take time
- Refresh the page
- Check Railway dashboard shows "Active" status

### Need to Update Code?
1. Make changes locally
2. Run and test: `rails server`
3. Commit: `git commit -am "Fix bug"`
4. Push: `git push`
5. Railway automatically redeploys!

---

## 📊 RAILWAY PRICING

| Plan | Cost | For You |
|------|------|---------|
| Free Tier | $0 | ✅ Enough for assignment |
| Includes | $5/month credit | Covers small Rails app |
| Overage | $0.80/hour | Unlikely to exceed |

**You'll pay $0** unless you significantly exceed free tier (unlikely).

---

## 🎯 WHAT IF YOU WANT TO ADD A CUSTOM DOMAIN?

Railway allows custom domains for $1/month:
- `webdropdead.yourname.com`
- But not needed for this assignment
- Your Railway URL is fine

---

## 🔄 COMPARED: Local vs Cloud

| Aspect | Keeping Laptop On | Railway.app |
|--------|------------------|-------------|
| Cost | $0 (electricity) | $0 |
| Setup | 1 minute | 5 minutes |
| Laptop must stay on | ✅ YES | ❌ NO |
| Always running | ✅ YES | ✅ YES |
| Can close laptop | ❌ NO | ✅ YES |
| Uptime guarantee | ⚠️ 99% (if no crashes) | ✅ 99.9% |
| Support | None | Railway support |

**Railway is clearly better!** ✅

---

## 🚀 QUICK REFERENCE

```powershell
# 1. Create GitHub account (if needed)
# Go to github.com, sign up

# 2. Create repo on GitHub
# Click "New" in GitHub dashboard

# 3. Push your code
cd C:\Users\batma\OneDrive\Documents\cis3260 m3\cis3260-A2
git remote add origin https://github.com/YOUR_USERNAME/cis3260-A2.git
git push -u origin master

# 4. Go to Railway
# https://railway.app
# Click "New Project"
# Select "Deploy from GitHub"
# Select your repository
# Wait for deployment

# 5. Copy your URL
# Share with TA

# Done! No laptop needed! ✅
```

---

## ❓ WHAT ABOUT THE ZIP FILE?

You still need to submit to Courselink:
- Upload the ZIP file: `cis3260-A2-submission.zip`
- **OR** provide the Railway URL: `https://your-railway-url.com`
- **OR** both

Your instructor will tell you which is preferred.

---

## ✨ FINAL STEPS

1. **Create GitHub account** (if needed)
2. **Push your code to GitHub**
3. **Deploy to Railway** (5 minutes, automatic)
4. **Get your public URL**
5. **Upload submission to Courselink** (with Railway URL)
6. **Close your laptop** - server keeps running! 🎉

---

**Result:** Your app runs 24/7 without your laptop! Perfect for Dec 4th deadline.

---

Generated: 2026-11-30 18:07
Assignment: CIS3260 Assignment 2 - WebDropDead
Next Step: Deploy to Railway.app
