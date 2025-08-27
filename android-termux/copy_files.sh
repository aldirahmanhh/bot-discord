#!/bin/bash

echo "📁 Copying GTID Bot files for Android/Termux"
echo "============================================="

# Check if shared directory exists
if [ ! -d "../shared" ]; then
    echo "❌ Error: shared directory not found!"
    echo "💡 Please make sure you're in the correct directory structure"
    exit 1
fi

# Copy bot files
echo "📋 Copying bot files..."
cp ../shared/bot.py .
cp ../shared/requirements.txt .
cp ../shared/config.py .

echo "✅ Files copied successfully!"
echo ""
echo "📝 Next steps:"
echo "1. Edit bot.py and add your Discord bot token"
echo "2. Run setup_termux.sh to install dependencies"
echo "3. Run launch.sh to start the bot"
echo ""
echo "💡 Tips:"
echo "- Use 'nano bot.py' to edit the bot file"
echo "- Use 'ls -la' to see all copied files"
