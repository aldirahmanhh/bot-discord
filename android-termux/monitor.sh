#!/bin/bash

# GTID Bot Monitoring Script
# Script untuk monitoring status dan performa bot

echo "📊 GTID Bot Monitor"
echo "==================="

# Set working directory
cd ~/gtid-bot

# Function untuk cek status bot
check_bot_status() {
    echo "🔍 Checking bot status..."
    
    # Cek apakah bot berjalan
    if pgrep -f "python bot.py" > /dev/null; then
        echo "✅ Bot is running"
        
        # Get PID
        PID=$(pgrep -f "python bot.py")
        echo "🆔 PID: $PID"
        
        # Get memory usage
        MEMORY=$(ps -o rss= -p $PID | awk '{print $1/1024 " MB"}')
        echo "💾 Memory: $MEMORY"
        
        # Get CPU usage
        CPU=$(ps -o %cpu= -p $PID)
        echo "🖥️ CPU: ${CPU}%"
        
        # Get uptime
        UPTIME=$(ps -o etime= -p $PID)
        echo "⏱️ Uptime: $UPTIME"
        
        return 0
    else
        echo "❌ Bot is not running"
        return 1
    fi
}

# Function untuk cek log
check_logs() {
    echo ""
    echo "📋 Recent logs (last 10 lines):"
    echo "================================"
    
    if [ -f "bot.log" ]; then
        tail -10 bot.log
    else
        echo "❌ No log file found"
    fi
}

# Function untuk cek disk usage
check_disk() {
    echo ""
    echo "💿 Disk usage:"
    echo "=============="
    du -sh . 2>/dev/null || echo "❌ Cannot check disk usage"
}

# Function untuk cek network
check_network() {
    echo ""
    echo "🌐 Network test:"
    echo "==============="
    
    # Test GTID API
    if curl -s --max-time 5 https://gtid.dev/api > /dev/null; then
        echo "✅ GTID API: Accessible"
    else
        echo "❌ GTID API: Not accessible"
    fi
    
    # Test Discord
    if curl -s --max-time 5 https://discord.com > /dev/null; then
        echo "✅ Discord: Accessible"
    else
        echo "❌ Discord: Not accessible"
    fi
}

# Function untuk cek environment
check_environment() {
    echo ""
    echo "⚙️ Environment check:"
    echo "===================="
    
    # Cek Python
    if command -v python > /dev/null; then
        PYTHON_VERSION=$(python --version 2>&1)
        echo "✅ Python: $PYTHON_VERSION"
    else
        echo "❌ Python: Not installed"
    fi
    
    # Cek dependencies
    echo "📦 Checking dependencies..."
    pip list | grep -E "(discord|requests|aiohttp)" || echo "❌ Some dependencies missing"
    
    # Cek bot.py file
    if [ -f "bot.py" ]; then
        echo "✅ bot.py file: Found"
        if grep -q "token = " bot.py; then
            echo "✅ Discord token: Configured in bot.py"
        else
            echo "❌ Discord token: Not configured in bot.py"
        fi
    else
        echo "❌ bot.py file: Not found"
    fi
}

# Function untuk restart bot
restart_bot() {
    echo ""
    echo "🔄 Restarting bot..."
    echo "===================="
    
    # Stop bot if running
    if pgrep -f "python bot.py" > /dev/null; then
        echo "🛑 Stopping bot..."
        pkill -f "python bot.py"
        sleep 2
    fi
    
    # Start bot
    echo "🚀 Starting bot..."
            nohup python bot.py > bot.log 2>&1 &
    
    # Wait a bit and check status
    sleep 3
    check_bot_status
}

# Main menu
show_menu() {
    echo ""
    echo "📋 Monitoring Menu:"
    echo "=================="
    echo "1. Check bot status"
    echo "2. View recent logs"
    echo "3. Check disk usage"
    echo "4. Test network"
    echo "5. Check environment"
    echo "6. Restart bot"
    echo "7. Full system check"
echo "8. Get Invite Link"
echo "9. Exit"
    echo ""
    read -p "Choose option (1-9): " choice
    
    case $choice in
        1) check_bot_status ;;
        2) check_logs ;;
        3) check_disk ;;
        4) check_network ;;
        5) check_environment ;;
        6) restart_bot ;;
        7) 
            check_bot_status
            check_logs
            check_disk
            check_network
            check_environment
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
}

# Check if running in interactive mode
if [ "$1" = "--auto" ]; then
    # Auto mode - just check status
    check_bot_status
    if [ $? -ne 0 ]; then
        echo "🔄 Auto-restarting bot..."
        restart_bot
    fi
else
    # Interactive mode
    while true; do
        show_menu
        echo ""
        read -p "Press Enter to continue..."
    done
fi

