#!/bin/bash

# GTID Bot Auto-restart Script
# Script ini akan restart bot secara otomatis jika crash

echo "🔄 GTID Bot Auto-restart Script"
echo "================================"

# Check if bot.py exists
if [ ! -f "bot.py" ]; then
    echo "❌ Error: bot.py not found!"
    echo "💡 Please make sure bot.py is in the current directory"
    exit 1
fi

# Counter untuk restart
restart_count=0
max_restarts=10

while [ $restart_count -lt $max_restarts ]; do
    echo "🚀 Starting GTID Bot... (Attempt $((restart_count + 1))/$max_restarts)"
    echo "⏰ $(date)"
    
    # Jalankan bot
    python bot.py
    
    # Cek exit code
    exit_code=$?
    
    echo "⚠️ Bot stopped with exit code: $exit_code"
    echo "⏰ $(date)"
    
    # Jika exit code 0, bot berhenti normal
    if [ $exit_code -eq 0 ]; then
        echo "✅ Bot stopped normally. Exiting..."
        break
    fi
    
    # Increment restart counter
    restart_count=$((restart_count + 1))
    
    # Jika masih ada kesempatan restart
    if [ $restart_count -lt $max_restarts ]; then
        echo "🔄 Restarting in 10 seconds..."
        sleep 10
    else
        echo "❌ Maximum restart attempts reached. Stopping..."
        break
    fi
done

echo "📊 Final restart count: $restart_count"
echo "⏰ Script ended at: $(date)"

