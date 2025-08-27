import os
from dotenv import load_dotenv

# Load environment variables
load_dotenv()

# Bot Configuration
BOT_TOKEN = os.getenv('DISCORD_TOKEN')
BOT_PREFIX = '!'

# GTID API Configuration
GTID_API_URL = "https://gtid.dev/api"
API_TIMEOUT = 10

# Bot Status Configuration
STATUS_UPDATE_INTERVAL = 300  # 5 minutes in seconds
STATUS_MESSAGE = "GTID API | !help"

# Embed Colors
COLORS = {
    'success': 0x00ff00,  # Green
    'error': 0xff0000,    # Red
    'info': 0x0099ff,     # Blue
    'warning': 0xffaa00,  # Orange
    'purple': 0x9932cc,   # Purple
    'gold': 0xffd700      # Gold
}

# Error Messages
ERROR_MESSAGES = {
    'api_error': '❌ Tidak dapat mengambil data dari GTID API',
    'no_data': '❌ Data tidak tersedia',
    'invalid_command': '❌ Perintah tidak ditemukan. Gunakan `!help` untuk melihat daftar perintah.',
    'no_permission': '❌ Anda tidak memiliki izin untuk menggunakan perintah ini.',
    'token_missing': '❌ Error: DISCORD_TOKEN environment variable not set'
}

# Success Messages
SUCCESS_MESSAGES = {
    'bot_ready': '🤖 Bot telah login sebagai {}',
    'connected_servers': '📊 Terhubung ke {} server',
    'data_fetched': '✅ Data berhasil diambil dari GTID API'
}

