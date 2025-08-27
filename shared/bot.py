import discord
from discord.ext import commands, tasks
import requests
import json
import asyncio
from datetime import datetime
import time

# Bot configuration
intents = discord.Intents.default()
intents.message_content = True
intents.guilds = True

bot = commands.Bot(command_prefix='!', intents=intents)

# GTID API URL
GTID_API_URL = "https://gtid.dev/api"

class GTIDBot:
    def __init__(self):
        self.api_url = GTID_API_URL
        self.last_data = None
        
    async def fetch_gtid_data(self):
        """Fetch data from GTID API"""
        try:
            response = requests.get(self.api_url, timeout=10)
            response.raise_for_status()
            return response.json()
        except requests.RequestException as e:
            print(f"Error fetching GTID data: {e}")
            return None
    
    def format_player_data(self, data):
        """Format player data for display"""
        if not data or 'playerData' not in data:
            return "❌ Data tidak tersedia"
        
        player_data = data['playerData']
        online_users = player_data.get('online_user', 0)
        
        return f"👥 **Pemain Online:** {online_users:,}"
    
    def format_price_data(self, data):
        """Format price data for display"""
        if not data or 'priceDL' not in data:
            return "❌ Data harga tidak tersedia"
        
        price_data = data['priceDL']
        price = price_data.get('price', 0)
        times = price_data.get('times', 'N/A')
        
        return f"💰 **Harga DL:** {price:,} | ⏰ **Update:** {times}"
    
    def format_mod_data(self, data):
        """Format mod data for display"""
        if not data or 'modData' not in data:
            return "❌ Data mod tidak tersedia"
        
        mod_data = data['modData']
        mods = mod_data.get('mods', [])
        
        if not mods:
            return "❌ Tidak ada data mod"
        
        mod_info = []
        for mod in mods:
            name = mod.get('name', 'Unknown')
            status = mod.get('status', 'Unknown')
            updated = mod.get('updated', 0)
            
            # Convert timestamp to readable format
            if updated:
                updated_time = datetime.fromtimestamp(updated).strftime('%Y-%m-%d %H:%M:%S')
            else:
                updated_time = 'N/A'
            
            status_emoji = "🟢" if status.lower() == "online" else "🔴"
            mod_info.append(f"{status_emoji} **{name}:** {status} | ⏰ {updated_time}")
        
        return "\n".join(mod_info)

# Initialize GTID bot
gtid_bot = GTIDBot()

@bot.event
async def on_ready():
    """Event triggered when bot is ready"""
    print(f'🤖 Bot telah login sebagai {bot.user.name}')
    print(f'🆔 Bot ID: {bot.user.id}')
    print(f'📊 Terhubung ke {len(bot.guilds)} server')
    print('=' * 50)
    
    # Start background tasks
    update_status.start()
    update_menu_embeds.start()
    
    # Set initial status
    await bot.change_presence(
        activity=discord.Activity(
            type=discord.ActivityType.watching,
            name="GTID API | !help"
        )
    )

@bot.command(name='gtid')
async def gtid_info(ctx):
    """Get current GTID information"""
    async with ctx.typing():
        # Fetch data from GTID API
        data = await gtid_bot.fetch_gtid_data()
        
        if not data:
            embed = discord.Embed(
                title="❌ Error",
                description="Tidak dapat mengambil data dari GTID API",
                color=discord.Color.red(),
                timestamp=datetime.now()
            )
            await ctx.send(embed=embed)
            return
        
        # Create embed
        embed = discord.Embed(
            title="🎮 GTID Information",
            description="Data real-time dari GTID API",
            color=discord.Color.blue(),
            timestamp=datetime.now()
        )
        
        # Add fields
        embed.add_field(
            name="👥 Player Data",
            value=gtid_bot.format_player_data(data),
            inline=False
        )
        
        embed.add_field(
            name="💰 Price Data",
            value=gtid_bot.format_price_data(data),
            inline=False
        )
        
        embed.add_field(
            name="🔧 Mod Status",
            value=gtid_bot.format_mod_data(data),
            inline=False
        )
        
        # Add footer
        embed.set_footer(
            text="Powered by GTID API | discord.gg/gtid",
            icon_url="https://cdn.discordapp.com/emojis/1234567890.png"
        )
        
        await ctx.send(embed=embed)

@bot.command(name='players')
async def player_count(ctx):
    """Get current player count"""
    data = await gtid_bot.fetch_gtid_data()
    
    if not data or 'playerData' not in data:
        await ctx.send("❌ Tidak dapat mengambil data pemain")
        return
    
    online_users = data['playerData'].get('online_user', 0)
    
    embed = discord.Embed(
        title="👥 Player Count",
        description=f"**Pemain Online:** {online_users:,}",
        color=discord.Color.green(),
        timestamp=datetime.now()
    )
    
    await ctx.send(embed=embed)

@bot.command(name='price')
async def price_info(ctx):
    """Get current DL price"""
    data = await gtid_bot.fetch_gtid_data()
    
    if not data or 'priceDL' not in data:
        await ctx.send("❌ Tidak dapat mengambil data harga")
        return
    
    price_data = data['priceDL']
    price = price_data.get('price', 0)
    times = price_data.get('times', 'N/A')
    
    embed = discord.Embed(
        title="💰 DL Price",
        description=f"**Harga:** {price:,}\n**Update:** {times}",
        color=discord.Color.gold(),
        timestamp=datetime.now()
    )
    
    await ctx.send(embed=embed)

@bot.command(name='mods')
async def mod_status(ctx):
    """Get mod status"""
    data = await gtid_bot.fetch_gtid_data()
    
    if not data or 'modData' not in data:
        await ctx.send("❌ Tidak dapat mengambil data mod")
        return
    
    mod_info = gtid_bot.format_mod_data(data)
    
    embed = discord.Embed(
        title="🔧 Mod Status",
        description=mod_info,
        color=discord.Color.purple(),
        timestamp=datetime.now()
    )
    
    await ctx.send(embed=embed)

@bot.command(name='ping')
async def ping(ctx):
    """Check bot latency"""
    latency = round(bot.latency * 1000)
    
    embed = discord.Embed(
        title="🏓 Pong!",
        description=f"**Latency:** {latency}ms",
        color=discord.Color.green(),
        timestamp=datetime.now()
    )
    
    await ctx.send(embed=embed)

@bot.command(name='invite')
async def invite_link(ctx):
    """Get bot invite link"""
    # Generate invite link with required permissions
    invite_url = discord.utils.oauth_url(
        bot.user.id,
        permissions=discord.Permissions(
            send_messages=True,
            embed_links=True,
            read_message_history=True,
            use_external_emojis=True,
            add_reactions=True
        )
    )
    
    embed = discord.Embed(
        title="🔗 Invite GTID Bot",
        description="Klik link di bawah untuk invite bot ke server Anda:",
        color=discord.Color.blue(),
        timestamp=datetime.now()
    )
    
    embed.add_field(
        name="📋 Permissions yang Dibutuhkan:",
        value="• Send Messages\n• Embed Links\n• Read Message History\n• Use External Emojis\n• Add Reactions",
        inline=False
    )
    
    embed.add_field(
        name="🔗 Link Invite:",
        value=f"[Klik di sini untuk invite bot]({invite_url})",
        inline=False
    )
    
    embed.set_footer(text="Bot dibuat untuk Termux Android")
    
    await ctx.send(embed=embed)

@bot.command(name='menu')
async def setup_menu(ctx):
    """Setup auto-updating GTID menu embed"""
    # Check if user has manage messages permission
    if not ctx.author.guild_permissions.manage_messages:
        await ctx.send("❌ Anda memerlukan permission 'Manage Messages' untuk menggunakan command ini.")
        return
    
    # Create the menu embed
    embed = discord.Embed(
        title="🎮 GTID Information Center",
        description="Informasi real-time dari GTID API\n*Auto-update setiap 1 menit*",
        color=discord.Color.blue(),
        timestamp=datetime.now()
    )
    
    # Fetch current data
    data = await gtid_bot.fetch_gtid_data()
    
    if data:
        # Player data
        player_data = data.get('playerData', {})
        online_users = player_data.get('online_user', 0)
        embed.add_field(
            name="👥 Player Status",
            value=f"**Online:** {online_users:,} players",
            inline=True
        )
        
        # Price data
        price_data = data.get('priceDL', {})
        price = price_data.get('price', 0)
        times = price_data.get('times', 'N/A')
        embed.add_field(
            name="💰 DL Price",
            value=f"**Price:** {price:,}\n**Update:** {times}",
            inline=True
        )
        
        # Mod data
        mod_data = data.get('modData', {})
        mods = mod_data.get('mods', [])
        if mods:
            mod_status = []
            for mod in mods:
                name = mod.get('name', 'Unknown')
                status = mod.get('status', 'Unknown')
                status_emoji = "🟢" if status.lower() == "online" else "🔴"
                mod_status.append(f"{status_emoji} {name}: {status}")
            
            embed.add_field(
                name="🔧 Mod Status",
                value="\n".join(mod_status),
                inline=False
            )
    else:
        embed.add_field(
            name="❌ Data Error",
            value="Tidak dapat mengambil data dari GTID API",
            inline=False
        )
    
    # Add footer
    embed.set_footer(text="GTID Bot | Auto-update setiap 1 menit | discord.gg/gtid")
    
    # Send the menu
    menu_message = await ctx.send(embed=embed)
    
    # Store message info for auto-update
    bot.menu_messages = getattr(bot, 'menu_messages', {})
    bot.menu_messages[ctx.channel.id] = {
        'message_id': menu_message.id,
        'channel_id': ctx.channel.id,
        'guild_id': ctx.guild.id
    }
    
    await ctx.send("✅ Menu GTID berhasil dibuat! Menu akan auto-update setiap 1 menit.")

@bot.command(name='updatemenu')
async def update_menu(ctx):
    """Manually update the GTID menu"""
    # Check if user has manage messages permission
    if not ctx.author.guild_permissions.manage_messages:
        await ctx.send("❌ Anda memerlukan permission 'Manage Messages' untuk menggunakan command ini.")
        return
    
    # Check if menu exists in this channel
    bot.menu_messages = getattr(bot, 'menu_messages', {})
    if ctx.channel.id not in bot.menu_messages:
        await ctx.send("❌ Tidak ada menu GTID di channel ini. Gunakan `!menu` untuk membuat menu.")
        return
    
    menu_info = bot.menu_messages[ctx.channel.id]
    
    try:
        # Get the message
        channel = bot.get_channel(menu_info['channel_id'])
        message = await channel.fetch_message(menu_info['message_id'])
        
        # Update the embed
        embed = discord.Embed(
            title="🎮 GTID Information Center",
            description="Informasi real-time dari GTID API\n*Auto-update setiap 1 menit*",
            color=discord.Color.blue(),
            timestamp=datetime.now()
        )
        
        # Fetch current data
        data = await gtid_bot.fetch_gtid_data()
        
        if data:
            # Player data
            player_data = data.get('playerData', {})
            online_users = player_data.get('online_user', 0)
            embed.add_field(
                name="👥 Player Status",
                value=f"**Online:** {online_users:,} players",
                inline=True
            )
            
            # Price data
            price_data = data.get('priceDL', {})
            price = price_data.get('price', 0)
            times = price_data.get('times', 'N/A')
            embed.add_field(
                name="💰 DL Price",
                value=f"**Price:** {price:,}\n**Update:** {times}",
                inline=True
            )
            
            # Mod data
            mod_data = data.get('modData', {})
            mods = mod_data.get('mods', [])
            if mods:
                mod_status = []
                for mod in mods:
                    name = mod.get('name', 'Unknown')
                    status = mod.get('status', 'Unknown')
                    status_emoji = "🟢" if status.lower() == "online" else "🔴"
                    mod_status.append(f"{status_emoji} {name}: {status}")
                
                embed.add_field(
                    name="🔧 Mod Status",
                    value="\n".join(mod_status),
                    inline=False
                )
        else:
            embed.add_field(
                name="❌ Data Error",
                value="Tidak dapat mengambil data dari GTID API",
                inline=False
            )
        
        # Add footer
        embed.set_footer(text="GTID Bot | Auto-update setiap 1 menit | discord.gg/gtid")
        
        # Update the message
        await message.edit(embed=embed)
        await ctx.send("✅ Menu GTID berhasil diupdate!")
        
    except Exception as e:
        await ctx.send(f"❌ Error updating menu: {str(e)}")

@bot.command(name='removemenu')
async def remove_menu(ctx):
    """Remove the GTID menu from this channel"""
    # Check if user has manage messages permission
    if not ctx.author.guild_permissions.manage_messages:
        await ctx.send("❌ Anda memerlukan permission 'Manage Messages' untuk menggunakan command ini.")
        return
    
    # Check if menu exists in this channel
    bot.menu_messages = getattr(bot, 'menu_messages', {})
    if ctx.channel.id not in bot.menu_messages:
        await ctx.send("❌ Tidak ada menu GTID di channel ini.")
        return
    
    # Remove from storage
    del bot.menu_messages[ctx.channel.id]
    await ctx.send("✅ Menu GTID berhasil dihapus dari channel ini.")

@bot.command(name='gtidhelp')
async def gtid_help(ctx):
    """Show GTID bot help information"""
    embed = discord.Embed(
        title="🤖 GTID Bot Commands",
        description="Berikut adalah daftar perintah yang tersedia:",
        color=discord.Color.blue(),
        timestamp=datetime.now()
    )
    
    commands_list = [
        ("!gtid", "Menampilkan informasi lengkap GTID"),
        ("!players", "Menampilkan jumlah pemain online"),
        ("!price", "Menampilkan harga DL terkini"),
        ("!mods", "Menampilkan status mod"),
        ("!ping", "Cek latency bot"),
        ("!invite", "Dapatkan link invite bot"),
        ("!menu", "Buat menu embed auto-update"),
        ("!updatemenu", "Update menu manual"),
        ("!removemenu", "Hapus menu dari channel"),
        ("!gtidhelp", "Menampilkan bantuan ini")
    ]
    
    for cmd, desc in commands_list:
        embed.add_field(name=cmd, value=desc, inline=False)
    
    embed.set_footer(text="Bot dibuat untuk Termux Android")
    
    await ctx.send(embed=embed)

# Handle help command using event
@bot.event
async def on_message(message):
    """Handle help command and other messages"""
    if message.author == bot.user:
        return
    
    # Check if message is help command
    if message.content.lower() in ['!help', '!h']:
        embed = discord.Embed(
            title="🤖 GTID Bot Help",
            description="Gunakan `!gtidhelp` untuk melihat daftar perintah lengkap",
            color=discord.Color.blue(),
            timestamp=datetime.now()
        )
        
        embed.add_field(
            name="📋 Quick Commands",
            value="• `!gtid` - Info lengkap GTID\n• `!players` - Jumlah pemain\n• `!price` - Harga DL\n• `!mods` - Status mod",
            inline=False
        )
        
        embed.add_field(
            name="🔧 Other Commands",
            value="• `!ping` - Cek latency\n• `!invite` - Link invite bot\n• `!menu` - Menu auto-update\n• `!gtidhelp` - Bantuan lengkap",
            inline=False
        )
        
        embed.set_footer(text="Bot dibuat untuk Termux Android")
        
        await message.channel.send(embed=embed)
        return
    
    # Process other commands normally
    await bot.process_commands(message)

@tasks.loop(minutes=1)
async def update_status():
    """Update bot status every 1 minute"""
    try:
        data = await gtid_bot.fetch_gtid_data()
        if data and 'playerData' in data:
            online_users = data['playerData'].get('online_user', 0)
            await bot.change_presence(
                activity=discord.Activity(
                    type=discord.ActivityType.watching,
                    name=f"{online_users:,} players online"
                )
            )
    except Exception as e:
        print(f"Error updating status: {e}")

@tasks.loop(minutes=1)
async def update_menu_embeds():
    """Auto-update all GTID menu embeds every 1 minute"""
    try:
        bot.menu_messages = getattr(bot, 'menu_messages', {})
        if not bot.menu_messages:
            return
        
        # Fetch latest data
        data = await gtid_bot.fetch_gtid_data()
        
        # Update each menu
        for channel_id, menu_info in list(bot.menu_messages.items()):
            try:
                # Get the channel and message
                channel = bot.get_channel(menu_info['channel_id'])
                if not channel:
                    continue
                
                message = await channel.fetch_message(menu_info['message_id'])
                
                # Create updated embed
                embed = discord.Embed(
                    title="🎮 GTID Information Center",
                    description="Informasi real-time dari GTID API\n*Auto-update setiap 1 menit*",
                    color=discord.Color.blue(),
                    timestamp=datetime.now()
                )
                
                if data:
                    # Player data
                    player_data = data.get('playerData', {})
                    online_users = player_data.get('online_user', 0)
                    embed.add_field(
                        name="👥 Player Status",
                        value=f"**Online:** {online_users:,} players",
                        inline=True
                    )
                    
                    # Price data
                    price_data = data.get('priceDL', {})
                    price = price_data.get('price', 0)
                    times = price_data.get('times', 'N/A')
                    embed.add_field(
                        name="💰 DL Price",
                        value=f"**Price:** {price:,}\n**Update:** {times}",
                        inline=True
                    )
                    
                    # Mod data
                    mod_data = data.get('modData', {})
                    mods = mod_data.get('mods', [])
                    if mods:
                        mod_status = []
                        for mod in mods:
                            name = mod.get('name', 'Unknown')
                            status = mod.get('status', 'Unknown')
                            status_emoji = "🟢" if status.lower() == "online" else "🔴"
                            mod_status.append(f"{status_emoji} {name}: {status}")
                        
                        embed.add_field(
                            name="🔧 Mod Status",
                            value="\n".join(mod_status),
                            inline=False
                        )
                else:
                    embed.add_field(
                        name="❌ Data Error",
                        value="Tidak dapat mengambil data dari GTID API",
                        inline=False
                    )
                
                # Add footer
                embed.set_footer(text="GTID Bot | Auto-update setiap 1 menit | discord.gg/gtid")
                
                # Update the message
                await message.edit(embed=embed)
                print(f"✅ Updated menu in channel {channel_id}")
                
            except Exception as e:
                print(f"❌ Error updating menu in channel {channel_id}: {e}")
                # Remove invalid menu from storage
                try:
                    del bot.menu_messages[channel_id]
                except:
                    pass
                    
    except Exception as e:
        print(f"Error in update_menu_embeds: {e}")

@bot.event
async def on_command_error(ctx, error):
    """Handle command errors"""
    if isinstance(error, commands.CommandNotFound):
        await ctx.send("❌ Perintah tidak ditemukan. Gunakan `!gtidhelp` untuk melihat daftar perintah.")
    elif isinstance(error, commands.MissingPermissions):
        await ctx.send("❌ Anda tidak memiliki izin untuk menggunakan perintah ini.")
    else:
        await ctx.send(f"❌ Terjadi kesalahan: {str(error)}")

# Main function
def main():
    """Main function to run the bot"""
    print("🚀 Starting GTID Discord Bot...")
    print("📱 Compatible with Termux Android")
    print("=" * 50)
    
    # Bot token - ganti dengan token bot Anda
    token = "os.getenv("DISCORD_TOKEN")"  # Ganti dengan token bot Anda
    
    if not token or token == "your_bot_token_here":
        print("❌ Error: Token bot belum dikonfigurasi")
        print("💡 Cara setup:")
        print("1. Buat bot di https://discord.com/developers/applications")
        print("2. Copy token bot")
        print("3. Ganti token di file bot.py baris 295")
        return
    
    try:
        bot.run(token)
    except discord.LoginFailure:
        print("❌ Error: Invalid bot token")
    except Exception as e:
        print(f"❌ Error starting bot: {e}")

if __name__ == "__main__":
    main()
