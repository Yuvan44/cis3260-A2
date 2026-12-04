#!/bin/bash
# WebDropDead - School Server Deployment Script
# Run this script on the school server to automatically deploy your app

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}╔═══════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║   WebDropDead - Automatic School Server Deployment       ║${NC}"
echo -e "${GREEN}╚═══════════════════════════════════════════════════════════╝${NC}"

# Check if student ID is provided
if [ -z "$1" ]; then
    echo -e "${RED}❌ Usage: $0 <your_student_id>${NC}"
    echo "Example: $0 1214720"
    exit 1
fi

STUDENT_ID=$1
PROJECT_DIR="cis3260_webdropdead"
PORT=33000

echo -e "${YELLOW}📋 Configuration:${NC}"
echo "   Student ID: $STUDENT_ID"
echo "   Project Directory: $PROJECT_DIR"
echo "   Port: $PORT"
echo ""

# Step 1: Create project directory
echo -e "${YELLOW}📁 Step 1: Creating project directory...${NC}"
mkdir -p $PROJECT_DIR
cd $PROJECT_DIR
echo -e "${GREEN}✅ Created $PROJECT_DIR${NC}"
echo ""

# Step 2: Clone repository
echo -e "${YELLOW}📥 Step 2: Cloning GitHub repository...${NC}"
if [ -d "cis3260-A2" ]; then
    echo "   Repository already exists, pulling latest changes..."
    cd cis3260-A2
    git pull origin master
    cd ..
else
    git clone https://github.com/Yuvan44/cis3260-A2.git
fi
cd cis3260-A2
echo -e "${GREEN}✅ Repository ready${NC}"
echo ""

# Step 3: Configure bundler
echo -e "${YELLOW}⚙️  Step 3: Configuring bundler...${NC}"
bundle config set --local path 'vendor/bundle'
echo -e "${GREEN}✅ Bundler configured${NC}"
echo ""

# Step 4: Install gems
echo -e "${YELLOW}📦 Step 4: Installing gems (this may take several minutes)...${NC}"
bundle install --jobs 4
if [ $? -ne 0 ]; then
    echo -e "${RED}❌ Bundle install failed${NC}"
    exit 1
fi
echo -e "${GREEN}✅ Gems installed${NC}"
echo ""

# Step 5: Configure Rails server
echo -e "${YELLOW}🔧 Step 5: Configuring Rails for school server...${NC}"
# Check if the config line already exists
if ! grep -q "config.hosts << \"cis3260.socs.uoguelph.ca\"" config/environments/development.rb; then
    # Find the line before "end" and insert the config line
    sed -i "/^end$/i\  config.hosts << \"cis3260.socs.uoguelph.ca\"" config/environments/development.rb
    echo -e "${GREEN}✅ Server configuration added${NC}"
else
    echo -e "${GREEN}✅ Server already configured${NC}"
fi
echo ""

# Step 6: Stop any existing Rails server
echo -e "${YELLOW}🛑 Step 6: Stopping any existing Rails servers...${NC}"
pkill -f "rails server" || true
sleep 2
echo -e "${GREEN}✅ Old servers stopped${NC}"
echo ""

# Step 7: Start Rails server
echo -e "${YELLOW}🚀 Step 7: Starting Rails server on port $PORT...${NC}"
rails server -d -p $PORT -b 0.0.0.0

# Wait a moment for server to start
sleep 3

# Check if server is running
if ps aux | grep -q "[r]ails server.*$PORT"; then
    echo -e "${GREEN}✅ Rails server started!${NC}"
    echo ""
    echo -e "${GREEN}╔═══════════════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║                   ✨ DEPLOYMENT COMPLETE ✨               ║${NC}"
    echo -e "${GREEN}╚═══════════════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${GREEN}📱 Access your app at:${NC}"
    echo -e "   ${YELLOW}http://cis3260.socs.uoguelph.ca:$PORT${NC}"
    echo ""
    echo -e "${GREEN}📋 Useful Commands:${NC}"
    echo "   View logs:    tail -f log/development.log"
    echo "   Stop server:  pkill -f 'rails server'"
    echo "   Restart:      pkill -f 'rails server' && rails server -d -p $PORT -b 0.0.0.0"
    echo "   Update code:  git pull origin master && bundle install"
    echo ""
    echo -e "${GREEN}✅ Ready for submission!${NC}"
else
    echo -e "${RED}❌ Server failed to start${NC}"
    echo "Check logs: tail -f log/development.log"
    exit 1
fi
