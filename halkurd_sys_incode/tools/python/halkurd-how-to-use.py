#!/usr/bin/env python3
import tkinter as tk
from tkinter import scrolledtext

def close_window():
    root.destroy()

# Main Window Setup
root = tk.Tk()
root.title("Halkurd Linux - User Guide")
root.geometry("750x600")
root.configure(bg="#0f1713") # Very dark green background
root.resizable(False, False)

# Header Frame (Matches Welcome Screen)
header = tk.Frame(root, bg="#1a2b22", height=100)
header.pack(fill=tk.X)

# Logo
logo_label = tk.Label(header, text="H", font=("Arial", 50, "bold"), fg="#4CAF50", bg="#1a2b22")
logo_label.pack(side=tk.LEFT, padx=30)

# Title Frame
title_frame = tk.Frame(header, bg="#1a2b22")
title_frame.pack(side=tk.LEFT, pady=15)
tk.Label(title_frame, text="User Guide", font=("Arial", 24, "bold"), fg="#ffffff", bg="#1a2b22").pack(anchor="w")
tk.Label(title_frame, text="Everything you need to know about Halkurd", font=("Arial", 12, "italic"), fg="#8BC34A", bg="#1a2b22").pack(anchor="w")

# Content Frame
content_frame = tk.Frame(root, bg="#0f1713", padx=30, pady=20)
content_frame.pack(fill=tk.BOTH, expand=True)

# Scrolled Text Area
text_area = scrolledtext.ScrolledText(
    content_frame, 
    wrap=tk.WORD, 
    bg="#141f1a", 
    fg="#e0e0e0", 
    font=("Arial", 11), 
    borderwidth=0, 
    highlightthickness=1,
    highlightbackground="#2d5a27"
)
text_area.pack(fill=tk.BOTH, expand=True)

guide_text = """Welcome to Halkurd (Installed Mode)!

1. Desktop Environment:
Halkurd uses XFCE. You can find your apps in the top-left menu.

2. System Updates:
Keep your system up to date and secure. Open the terminal and run:
   sudo apt update && sudo apt upgrade
Or use our custom rolling update command:
   halkurd-update

3. Installing Software:
To install new applications:
   sudo apt install <package-name>

4. Terminal Basics:
The terminal is your most powerful tool. Here are some basics:
   pwd   - Show current directory
   ls    - List files
   cd    - Change directory
   mkdir -p - Create a new folder
   rm    - Remove a file
Use 'man <command>' or '<command> --help' for more information.

5. Backups:
To backup your home directory and system configurations:
   halkurd-backup

Official Website: https://karamuser.github.io/halkurd
"""

text_area.insert(tk.INSERT, guide_text)
text_area.config(state=tk.DISABLED) # Make read-only

# Footer Frame (Buttons)
footer = tk.Frame(root, bg="#0f1713", pady=20)
footer.pack(fill=tk.X)

btn_close = tk.Button(
    footer, 
    text="Got it, Close", 
    command=close_window, 
    bg="#2d5a27", 
    fg="white", 
    font=("Arial", 12, "bold"), 
    relief="flat", 
    padx=30, 
    pady=8,
    cursor="hand2"
)
btn_close.pack()

root.mainloop()
