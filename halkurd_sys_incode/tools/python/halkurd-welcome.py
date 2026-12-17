#!/usr/bin/env python3
import tkinter as tk
import subprocess
import sys

def install_halkurd():
    subprocess.Popen(["halkurd-installer"])
    root.destroy()

def close_window():
    root.destroy()

# Main Window Setup
root = tk.Tk()
root.title("Halkurd Linux - Live Environment")
root.geometry("700x600")
root.configure(bg="#0f1713") # Very dark green background
root.resizable(False, False)

# Header Frame (Dark Green)
header = tk.Frame(root, bg="#1a2b22", height=120)
header.pack(fill=tk.X)

# Logo (Using a large H as placeholder for the image)
logo_label = tk.Label(header, text="H", font=("Arial", 60, "bold"), fg="#4CAF50", bg="#1a2b22")
logo_label.pack(side=tk.LEFT, padx=30)

# Title and Slogan
title_frame = tk.Frame(header, bg="#1a2b22")
title_frame.pack(side=tk.LEFT, pady=20)
tk.Label(title_frame, text="Welcome to Halkurd", font=("Arial", 26, "bold"), fg="#ffffff", bg="#1a2b22").pack(anchor="w")
tk.Label(title_frame, text="From the highest peak, your journey begins", font=("Arial", 12, "italic"), fg="#8BC34A", bg="#1a2b22").pack(anchor="w")

# Content Frame (Text Area)
content_frame = tk.Frame(root, bg="#0f1713", padx=30, pady=20)
content_frame.pack(fill=tk.BOTH, expand=True)

about_text = """
About Halkurd:
Halkurd is a distribution derived from Debian 12 (Bookworm).
Its name originates from the Iraqi mountain Halkurd — the highest peak in Iraq.

How to Use:
It is easy to use, relying on the lightweight and user-friendly Xfce desktop environment.

Included Applications:
Firefox • VLC • GIMP • OBS Studio • Vim • Tilix • Thunar

About the Project:
This distribution was created by authentic Iraqi hands and is one of the first Iraqi distributions — developed to address the scarcity of such projects in the country.

As the developer, I hope this distribution helps foster the spread of programming in my homeland.
"""

text_area = tk.Text(content_frame, wrap=tk.WORD, bg="#0f1713", fg="#cccccc", font=("Arial", 11), borderwidth=0, highlightthickness=0)
text_area.insert(tk.END, about_text)
text_area.config(state=tk.DISABLED)
text_area.pack(fill=tk.BOTH, expand=True)

# Footer Frame (Buttons)
footer = tk.Frame(root, bg="#0f1713", pady=20)
footer.pack(fill=tk.X)

btn_install = tk.Button(footer, text="Install Halkurd", command=install_halkurd, bg="#2d5a27", fg="white", font=("Arial", 12, "bold"), relief="flat", padx=30, pady=10, cursor="hand2")
btn_install.pack(side=tk.LEFT, padx=30)

btn_close = tk.Button(footer, text="Continue to Desktop", command=close_window, bg="#333333", fg="white", font=("Arial", 12), relief="flat", padx=30, pady=10, cursor="hand2")
btn_close.pack(side=tk.RIGHT, padx=30)

root.mainloop()
