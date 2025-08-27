#!/bin/bash

# GTID Bot Launcher
# Script untuk menjalankan bot dengan berbagai opsi

echo "🚀 GTID Bot Launcher"
echo "===================="

# Check if bot.py exists
if [ ! -f "bot.py" ]; then
    echo "❌ Error: bot.py not found!"
    echo "💡 Please make sure bot.py is in the current directory"
    echo "   or copy all files from shared/ folder to this directory"
    exit 1
fi

# Function untuk start bot normal
start_normal() {
    echo "🚀 Starting bot in normal mode..."
    python bot.py
}

# Function untuk start bot background
start_background() {
    echo "🚀 Starting bot in background mode..."
    nohup python bot.py > bot.log 2>&1 &
    echo "✅ Bot started in background"
    echo "📋 Use 'tail -f bot.log' to view logs"
    echo "🆔 PID: $!"
}

# Function untuk start dengan auto-restart
start_auto_restart() {
    echo "🚀 Starting bot with auto-restart..."
    ./restart.sh
}

# Function untuk start dengan monitoring
start_with_monitor() {
    echo "🚀 Starting bot with monitoring..."
    nohup python bot.py > bot.log 2>&1 &
    BOT_PID=$!
    echo "✅ Bot started with PID: $BOT_PID"
    
    # Start monitoring in background
    nohup ./monitor.sh --auto > monitor.log 2>&1 &
    echo "📊 Monitoring started"
    
    echo "📋 Commands:"
    echo "  - View bot logs: tail -f bot.log"
    echo "  - View monitor logs: tail -f monitor.log"
    echo "  - Check status: ./monitor.sh"
    echo "  - Stop bot: kill $BOT_PID"
}

# Show menu
echo ""
echo "📋 Launch Options:"
echo "=================="
echo "1. Start bot (normal mode)"
echo "2. Start bot (background mode)"
echo "3. Start bot (auto-restart mode)"
echo "4. Start bot (with monitoring)"
echo "5. Check bot status"
echo "6. Stop bot"
echo "7. View logs"
echo "8. Get Invite Link"
echo "9. Exit"
echo ""

read -p "Choose option (1-9): " choice

case $choice in
    1) start_normal ;;
    2) start_background ;;
    3) start_auto_restart ;;
    4) start_with_monitor ;;
    5) ./monitor.sh ;;
    6) 
        echo "🛑 Stopping bot..."
        pkill -f "python bot.py"
        echo "✅ Bot stopped"
        ;;
    7) 
        echo "📋 Recent logs:"
        tail -20 bot.log 2>/dev/null || echo "❌ No log file found"
        ;;
    8) 
        echo ""
        echo "🔗 GTID Bot Invite Link"
        echo "======================"
        echo ""
        echo "📋 Bot Information:"
        echo "- Name: GTID Bot"
        echo "- Description: Bot untuk menampilkan informasi GTID real-time"
        echo ""
        echo "🔗 Invite Link:"
        echo "https://discord.com/api/oauth2/authorize?client_id=1279697928101040212&permissions=274877910016&scope=bot"
        echo ""
        echo "📋 Required Permissions:"
        echo "- Send Messages"
        echo "- Embed Links"
        echo "- Read Message History"
        echo "- Use External Emojis"
        echo "- Add Reactions"
        echo ""
        echo "💡 Cara invite:"
        echo "1. Copy link di atas"
        echo "2. Paste di browser"
        echo "3. Pilih server yang ingin diinvite"
        echo "4. Authorize bot"
        echo ""
        ;;
    9) echo "👋 Goodbye!"; exit 0 ;;
    *) echo "❌ Invalid option" ;;
esac

