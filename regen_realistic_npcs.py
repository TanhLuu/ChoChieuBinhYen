# -*- coding: utf-8 -*-
import os

base_dir = r"assets\art\hub"

npcs = {
    "npc_customer.svg": """<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80">
  <defs>
    <linearGradient id="skin" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#ffcdb2"/><stop offset="100%" stop-color="#e29578"/></linearGradient>
    <linearGradient id="shirt" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#fdfcdc"/><stop offset="100%" stop-color="#dad7a4"/></linearGradient>
    <linearGradient id="pants" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#006d77"/><stop offset="100%" stop-color="#004d55"/></linearGradient>
  </defs>
  <ellipse cx="28" cy="76" rx="14" ry="4" fill="rgba(0,0,0,0.3)"/>
  <!-- Legs -->
  <path d="M 23 48 C 22 58 20 70 23 74 L 25 74 C 26 65 26 55 26 48 Z" fill="url(#skin)"/>
  <path d="M 33 48 C 34 58 36 70 33 74 L 31 74 C 30 65 30 55 30 48 Z" fill="url(#skin)"/>
  <!-- Slippers -->
  <path d="M 20 74 C 20 72 26 72 26 74 C 26 76 20 76 20 74 Z" fill="#264653"/>
  <path d="M 30 74 C 30 72 36 72 36 74 C 36 76 30 76 30 74 Z" fill="#264653"/>
  <!-- Pants -->
  <path d="M 20 38 Q 28 42 36 38 C 38 46 38 52 34 52 L 28 45 L 22 52 C 18 52 18 46 20 38 Z" fill="url(#pants)"/>
  <path d="M 20 38 Q 28 42 36 38 L 36 39 Q 28 43 20 39 Z" fill="#003d45"/>
  <!-- Shirt -->
  <path d="M 18 20 C 28 15 38 20 40 28 C 39 36 36 40 34 40 L 22 40 C 20 40 17 36 16 28 C 16 25 17 22 18 20 Z" fill="url(#shirt)"/>
  <!-- Collar -->
  <path d="M 22 20 Q 28 26 34 20 L 28 22 Z" fill="#c3c08f"/>
  <!-- Arms -->
  <path d="M 16 28 C 14 36 12 44 14 48 C 16 48 16 42 18 36 L 20 28 Z" fill="url(#skin)"/>
  <path d="M 40 28 C 42 36 44 44 42 48 C 40 48 40 42 38 36 L 36 28 Z" fill="url(#skin)"/>
  <!-- Neck -->
  <path d="M 25 16 L 31 16 L 30 22 L 26 22 Z" fill="url(#skin)"/>
  <path d="M 25 18 L 31 18 L 30 21 L 26 21 Z" fill="#c47a5f"/> 
  <!-- Head -->
  <path d="M 22 2 C 34 2 40 8 36 16 C 34 20 22 20 20 16 C 16 8 22 2 22 2 Z" fill="url(#skin)"/>
  <!-- Hair -->
  <path d="M 20 10 C 18 4 28 -2 36 4 C 38 6 38 12 36 10 C 32 6 24 6 20 10 Z" fill="#2a1b12"/>
  <path d="M 21 2 C 28 -1 34 1 37 4 Q 30 2 21 2 Z" fill="#4a3122"/>
  <!-- Face Details -->
  <ellipse cx="25" cy="11" rx="1.5" ry="1.5" fill="#2a1b12"/>
  <ellipse cx="31" cy="11" rx="1.5" ry="1.5" fill="#2a1b12"/>
  <path d="M 28 13 L 29 15 L 27 15 Z" fill="#d28669"/>
  <!-- Eyebrows -->
  <path d="M 23 8 Q 25 7 27 9" fill="none" stroke="#2a1b12" stroke-width="1.5" stroke-linecap="round"/>
  <path d="M 29 9 Q 31 7 33 8" fill="none" stroke="#2a1b12" stroke-width="1.5" stroke-linecap="round"/>
</svg>""",

    "npc_female_citizen.svg": """<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80">
  <defs>
    <linearGradient id="fskin" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#ffe5d9"/><stop offset="100%" stop-color="#f4acb7"/></linearGradient>
    <linearGradient id="dress" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#d8e2dc"/><stop offset="100%" stop-color="#9d8189"/></linearGradient>
    <linearGradient id="scarf" x1="0" y1="0" x2="1" y2="1"><stop offset="0%" stop-color="#ffb5a7"/><stop offset="100%" stop-color="#fec5bb"/></linearGradient>
  </defs>
  <ellipse cx="28" cy="76" rx="11" ry="3" fill="rgba(0,0,0,0.3)"/>
  <!-- Legs -->
  <path d="M 24 50 C 24 60 22 72 24.5 74 C 26 74 27 60 27 50 Z" fill="url(#fskin)"/>
  <path d="M 32 50 C 32 60 34 72 31.5 74 C 30 74 29 60 29 50 Z" fill="url(#fskin)"/>
  <!-- Shoes -->
  <path d="M 22 73 C 24 71 27 71 27 74 C 27 76 22 76 22 73 Z" fill="#9d8189"/>
  <path d="M 34 73 C 32 71 29 71 29 74 C 29 76 34 76 34 73 Z" fill="#9d8189"/>
  <!-- Dress lower -->
  <path d="M 19 40 C 16 55 22 62 28 62 C 34 62 40 55 37 40 Z" fill="url(#dress)"/>
  <path d="M 22 40 C 22 55 26 60 28 60 C 30 60 34 55 34 40 Z" fill="#b99e9e" opacity="0.4"/>
  <!-- Dress upper -->
  <path d="M 20 24 C 28 20 36 24 35 40 L 21 40 C 20 30 18 26 20 24 Z" fill="url(#dress)"/>
  <!-- Scarf -->
  <path d="M 22 24 C 28 28 28 36 26 44 C 32 36 34 28 34 24 C 28 28 28 22 22 24 Z" fill="url(#scarf)"/>
  <!-- Arms -->
  <path d="M 20 26 C 15 36 18 46 22 44 C 20 40 18 36 22 30 Z" fill="url(#fskin)"/>
  <path d="M 36 26 C 41 36 38 46 34 44 C 36 40 38 36 34 30 Z" fill="url(#fskin)"/>
  <!-- Handbag -->
  <path d="M 15 38 C 15 45 22 52 28 52 C 34 52 41 45 41 38 Z" fill="none"/>
  <!-- Head -->
  <path d="M 22 6 C 34 6 36 12 34 18 C 30 22 26 22 22 18 C 18 12 20 6 22 6 Z" fill="url(#fskin)"/>
  <!-- Hair -->
  <path d="M 28 2 C 16 2 16 12 18 18 C 20 14 26 4 28 4 C 30 4 36 14 38 18 C 40 12 40 2 28 2 Z" fill="#3a2f2a"/>
  <!-- Hair bun -->
  <circle cx="28" cy="4" r="4" fill="#2a1f1a"/>
  <!-- Eyes -->
  <path d="M 23 12 Q 25 11 27 12 Q 25 13 23 12 Z" fill="#2a1f1a"/>
  <path d="M 29 12 Q 31 11 33 12 Q 31 13 29 12 Z" fill="#2a1f1a"/>
  <!-- Eyebrows -->
  <path d="M 24 10 Q 25 9 26 10" fill="none" stroke="#2a1f1a" stroke-width="1.2" stroke-linecap="round"/>
  <path d="M 30 10 Q 31 9 32 10" fill="none" stroke="#2a1f1a" stroke-width="1.2" stroke-linecap="round"/>
  <!-- Lips -->
  <path d="M 27 16 Q 28 17 29 16 Q 28 15 27 16 Z" fill="#e57373"/>
</svg>""",

    "npc_female_tea.svg": """<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80">
  <defs>
    <linearGradient id="tskin" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#ffdac1"/><stop offset="100%" stop-color="#e2a788"/></linearGradient>
    <linearGradient id="aodai" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#4ea8de"/><stop offset="100%" stop-color="#023e8a"/></linearGradient>
    <linearGradient id="apants" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#fdfcdc"/><stop offset="100%" stop-color="#d6cca9"/></linearGradient>
  </defs>
  <ellipse cx="28" cy="76" rx="14" ry="4" fill="rgba(0,0,0,0.3)"/>
  <!-- Ao dai Pants -->
  <path d="M 20 40 C 16 60 16 74 24 74 L 27 74 C 27 60 26 50 26 40 Z" fill="url(#apants)"/>
  <path d="M 36 40 C 40 60 40 74 32 74 L 29 74 C 29 60 30 50 30 40 Z" fill="url(#apants)"/>
  <!-- Shoes -->
  <path d="M 18 73 C 22 71 26 71 26 74 Z" fill="#000"/>
  <path d="M 38 73 C 34 71 30 71 30 74 Z" fill="#000"/>
  <!-- Ao dai flaps -->
  <path d="M 22 36 C 18 52 14 66 22 68 C 26 68 28 54 28 36 Z" fill="url(#aodai)"/>
  <path d="M 34 36 C 38 52 42 66 34 68 C 30 68 28 54 28 36 Z" fill="url(#aodai)"/>
  <!-- Ao dai Upper -->
  <path d="M 22 20 C 30 18 36 22 35 38 C 30 42 26 42 21 38 C 20 28 20 24 22 20 Z" fill="url(#aodai)"/>
  <!-- Shadow fold -->
  <path d="M 28 20 C 26 26 26 34 28 38 C 30 34 30 26 28 20 Z" fill="#0077b6" opacity="0.6"/>
  <!-- Arms & Tea tray -->
  <path d="M 16 34 C 18 26 22 22 24 20 C 22 22 18 26 18 34 Z" fill="url(#tskin)"/>
  <path d="M 40 34 C 38 26 34 22 32 20 C 34 22 38 26 38 34 Z" fill="url(#tskin)"/>
  <path d="M 16 34 C 20 42 36 42 40 34 Z" fill="#e0a96d"/> <!-- tray base -->
  <path d="M 16 34 C 20 38 36 38 40 34 Z" fill="#c38e55"/>
  <rect x="23" y="28" width="4" height="6" fill="#f4f1de" rx="1"/> <!-- Teacup 1 -->
  <rect x="29" y="28" width="4" height="6" fill="#f4f1de" rx="1"/> <!-- Teacup 2 -->
  <path d="M 28 16 C 28 12 30 8 32 6 C 30 8 26 12 28 16 Z" fill="rgba(255,255,255,0.4)"/> <!-- Steam -->
  <!-- Head -->
  <path d="M 24 6 C 32 6 34 10 32 16 C 30 20 26 20 24 16 C 22 10 22 6 24 6 Z" fill="url(#tskin)"/>
  <!-- Hair: traditional side sweep -->
  <path d="M 28 3 C 20 3 20 12 21 16 C 23 12 26 7 28 7 C 30 7 34 10 35 15 C 36 10 34 3 28 3 Z" fill="#1b120f"/>
  <!-- Long hair flowing back -->
  <path d="M 21 15 C 18 25 18 35 22 45 C 24 35 24 25 24 15 Z" fill="#1b120f"/>
  <!-- Face Details -->
  <path d="M 25 11 Q 26 10 27 11 Q 26 12 25 11 Z" fill="#1b120f"/>
  <path d="M 30 11 Q 31 10 32 11 Q 31 12 30 11 Z" fill="#1b120f"/>
  <!-- Eyebrows -->
  <path d="M 24 9 Q 25 8 26 9" fill="none" stroke="#1b120f" stroke-width="1.2" stroke-linecap="round"/>
  <path d="M 31 9 Q 32 8 33 9" fill="none" stroke="#1b120f" stroke-width="1.2" stroke-linecap="round"/>
  <path d="M 27 15 Q 28 16 29 15" fill="none" stroke="#e07a5f" stroke-width="1.5" stroke-linecap="round"/>
</svg>""",

    "npc_female_vendor.svg": """<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80">
  <defs>
    <linearGradient id="vskin" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#f5cab3"/><stop offset="100%" stop-color="#c98a6c"/></linearGradient>
    <linearGradient id="baba" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#83c5be"/><stop offset="100%" stop-color="#006d77"/></linearGradient>
    <linearGradient id="vpants" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#1d3557"/><stop offset="100%" stop-color="#112236"/></linearGradient>
  </defs>
  <ellipse cx="28" cy="76" rx="14" ry="4" fill="rgba(0,0,0,0.3)"/>
  <!-- Pants -->
  <path d="M 20 40 C 18 55 18 70 24 70 L 28 70 C 28 55 26 45 26 40 Z" fill="url(#vpants)"/>
  <path d="M 36 40 C 38 55 38 70 32 70 L 28 70 C 28 55 30 45 30 40 Z" fill="url(#vpants)"/>
  <!-- Bare feet -->
  <path d="M 20 70 C 20 76 26 76 26 72 Z" fill="url(#vskin)"/>
  <path d="M 36 70 C 36 76 30 76 30 72 Z" fill="url(#vskin)"/>
  <!-- Ao Ba Ba -->
  <path d="M 18 24 C 24 20 32 20 38 24 C 38 32 34 40 28 40 C 22 40 18 32 18 24 Z" fill="url(#baba)"/>
  <path d="M 28 20 C 32 26 34 32 28 40 C 24 32 26 26 28 20 Z" fill="#006d77" opacity="0.4"/>
  <path d="M 28 20 L 28 40" stroke="#005d67" stroke-width="1.5"/> <!-- buttons line -->
  <circle cx="28" cy="24" r="1.5" fill="#edf6f9"/>
  <circle cx="28" cy="29" r="1.5" fill="#edf6f9"/>
  <circle cx="28" cy="34" r="1.5" fill="#edf6f9"/>
  <!-- Sleeves -->
  <path d="M 18 24 L 14 34 L 18 36 Z" fill="url(#baba)"/>
  <path d="M 38 24 L 42 34 L 38 36 Z" fill="url(#baba)"/>
  <!-- Arms & Basket -->
  <path d="M 14 34 C 18 42 22 48 26 48 C 22 42 16 36 14 34 Z" fill="url(#vskin)"/>
  <path d="M 42 34 C 38 42 34 48 30 48 C 34 42 40 36 42 34 Z" fill="url(#vskin)"/>
  <path d="M 12 40 C 20 54 36 54 44 40 Z" fill="#d4a373"/> <!-- Basket -->
  <path d="M 14 43 L 42 43" stroke="#cc8e5e" stroke-width="1"/>
  <path d="M 16 46 L 40 46" stroke="#cc8e5e" stroke-width="1"/>
  <path d="M 20 50 L 36 50" stroke="#cc8e5e" stroke-width="1"/>
  <circle cx="22" cy="40" r="3" fill="#e76f51"/>
  <circle cx="28" cy="38" r="3.5" fill="#2a9d8f"/>
  <circle cx="34" cy="40" r="3" fill="#e9c46a"/>
  <!-- Face/Head under hat -->
  <path d="M 24 10 C 30 10 32 14 32 18 C 30 22 26 22 24 18 C 22 14 22 10 24 10 Z" fill="url(#vskin)"/>
  <!-- Bandana/Mask covering chin -->
  <path d="M 23 16 C 28 14 33 16 33 20 C 28 22 23 22 23 20 Z" fill="#9c6644"/>
  <!-- Eyes -->
  <ellipse cx="26" cy="14" rx="1.5" ry="1" fill="#2a1b12"/>
  <ellipse cx="30" cy="14" rx="1.5" ry="1" fill="#2a1b12"/>
  <path d="M 25 12 Q 26 11 27 12" fill="none" stroke="#2a1b12" stroke-width="1"/>
  <path d="M 29 12 Q 30 11 31 12" fill="none" stroke="#2a1b12" stroke-width="1"/>
  <!-- Non La (Conical Hat) -->
  <path d="M 10 12 C 18 0 38 0 46 12 C 38 15 18 15 10 12 Z" fill="#e9c46a"/>
  <!-- Hat ridges -->
  <path d="M 28 2 L 10 12" stroke="#d4a373" stroke-width="0.8"/>
  <path d="M 28 2 L 16 13" stroke="#d4a373" stroke-width="0.8"/>
  <path d="M 28 2 L 22 14" stroke="#d4a373" stroke-width="0.8"/>
  <path d="M 28 2 L 28 14" stroke="#d4a373" stroke-width="0.8"/>
  <path d="M 28 2 L 34 14" stroke="#d4a373" stroke-width="0.8"/>
  <path d="M 28 2 L 40 13" stroke="#d4a373" stroke-width="0.8"/>
  <path d="M 28 2 L 46 12" stroke="#d4a373" stroke-width="0.8"/>
</svg>""",

    "npc_oldman.svg": """<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80">
  <defs>
    <linearGradient id="o_skin" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#e8bf9c"/><stop offset="100%" stop-color="#c18e62"/></linearGradient>
    <linearGradient id="o_shirt" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#ffffff"/><stop offset="100%" stop-color="#d3d3d3"/></linearGradient>
    <linearGradient id="o_pants" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#4a403a"/><stop offset="100%" stop-color="#28211a"/></linearGradient>
  </defs>
  <ellipse cx="28" cy="76" rx="14" ry="4" fill="rgba(0,0,0,0.3)"/>
  <!-- Walking Stick -->
  <path d="M 44 30 L 40 76 L 38 76 L 42 30 Z" fill="#7f5539"/>
  <circle cx="43" cy="28" r="2.5" fill="#582f0e"/>
  <!-- Pants rolled up -->
  <path d="M 20 44 C 18 56 18 64 24 64 L 28 64 C 28 56 26 50 26 44 Z" fill="url(#o_pants)"/>
  <path d="M 36 44 C 38 56 36 64 32 64 L 28 64 C 28 56 30 50 30 44 Z" fill="url(#o_pants)"/>
  <!-- Rolled cuffs -->
  <rect x="19" y="62" width="6" height="4" rx="1" fill="#3a302a"/>
  <rect x="31" y="62" width="6" height="4" rx="1" fill="#3a302a"/>
  <!-- Bare legs -->
  <path d="M 21 66 C 21 72 25 76 25 72 Z" fill="url(#o_skin)"/>
  <path d="M 32 66 C 32 72 36 76 36 72 Z" fill="url(#o_skin)"/>
  <!-- Shirt, slightly hunched -->
  <path d="M 16 26 C 24 20 34 22 40 28 C 42 36 38 46 28 46 C 20 46 14 36 16 26 Z" fill="url(#o_shirt)"/>
  <path d="M 28 26 C 32 32 30 40 28 46 C 26 40 24 32 28 26 Z" fill="#c3c3c3" opacity="0.5"/>
  <path d="M 16 26 L 14 38 L 18 38 Z" fill="url(#o_shirt)"/> <!-- sleeve left -->
  <path d="M 40 28 L 42 40 L 38 40 Z" fill="url(#o_shirt)"/> <!-- sleeve right -->
  <!-- Hands -->
  <path d="M 14 38 C 16 44 24 44 26 44 C 24 40 20 40 16 38 Z" fill="url(#o_skin)"/>
  <path d="M 40 40 L 44 32 L 46 34 L 42 42 Z" fill="url(#o_skin)"/>
  <!-- Head -->
  <path d="M 22 6 C 32 6 34 14 32 20 C 30 24 24 24 22 20 C 18 14 18 6 22 6 Z" fill="url(#o_skin)"/>
  <path d="M 22 8 L 32 8" stroke="#ce9e7c" stroke-width="0.8"/> <!-- wrinkle -->
  <path d="M 23 10 L 31 10" stroke="#ce9e7c" stroke-width="0.8"/>
  <path d="M 23 12 Q 25 11 27 12 Q 25 13 23 12 Z" fill="#6c584c"/>
  <path d="M 29 12 Q 31 11 33 12 Q 31 13 29 12 Z" fill="#6c584c"/>
  <circle cx="25" cy="12" r="0.8" fill="#1b120f"/>
  <circle cx="31" cy="12" r="0.8" fill="#1b120f"/>
  <path d="M 24 16 L 28 17 L 27 19 L 25 18 Z" fill="#c18e62"/> <!-- saggy nose -->
  <path d="M 26 21 Q 28 20 30 21" fill="none" stroke="#6c584c" stroke-width="1.2"/> <!-- mouth -->
  <!-- Glasses -->
  <rect x="22" y="10" width="6" height="4" rx="1" fill="none" stroke="#ffe6a7" stroke-width="1"/>
  <rect x="28" y="10" width="6" height="4" rx="1" fill="none" stroke="#ffe6a7" stroke-width="1"/>
  <path d="M 18 12 L 22 12" stroke="#ffe6a7" stroke-width="1"/>
  <path d="M 34 12 L 38 12" stroke="#ffe6a7" stroke-width="1"/>
  <!-- Hair (Receding grey/white) -->
  <path d="M 18 12 C 16 8 20 2 24 4 C 20 6 18 10 18 12 Z" fill="#e0e1dd"/>
  <path d="M 38 12 C 40 8 36 2 32 4 C 36 6 38 10 38 12 Z" fill="#e0e1dd"/>
  <!-- Chin beard -->
  <path d="M 24 22 L 28 26 L 32 22 L 28 24 Z" fill="#e0e1dd"/>
</svg>""",

    "npc_vendor.svg": """<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80">
  <defs>
    <linearGradient id="mv_skin" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#d4a373"/><stop offset="100%" stop-color="#b07d5b"/></linearGradient>
    <linearGradient id="mv_shirt" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#c1121f"/><stop offset="100%" stop-color="#780000"/></linearGradient>
    <linearGradient id="mv_apron" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#2b2d42"/><stop offset="100%" stop-color="#000000"/></linearGradient>
    <linearGradient id="mv_pants" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#3a5a40"/><stop offset="100%" stop-color="#223326"/></linearGradient>
  </defs>
  <ellipse cx="28" cy="76" rx="14" ry="4" fill="rgba(0,0,0,0.3)"/>
  <!-- Legs -->
  <path d="M 22 48 C 20 60 20 72 26 72 L 28 72 C 28 60 26 50 26 48 Z" fill="url(#mv_pants)"/>
  <path d="M 34 48 C 36 60 36 72 30 72 L 28 72 C 28 60 30 50 30 48 Z" fill="url(#mv_pants)"/>
  <!-- Boots -->
  <path d="M 20 72 C 20 76 28 76 28 71 Z" fill="#1a1a1a"/>
  <path d="M 36 72 C 36 76 28 76 28 71 Z" fill="#1a1a1a"/>
  <!-- Shirt -->
  <path d="M 16 26 C 26 22 30 22 40 26 C 42 34 38 42 34 44 L 22 44 C 18 42 14 34 16 26 Z" fill="url(#mv_shirt)"/>
  <path d="M 28 26 C 32 30 32 38 34 44 L 22 44 C 24 38 24 30 28 26 Z" fill="#a4161a" opacity="0.6"/> <!-- folds -->
  <path d="M 16 26 C 14 34 12 40 14 42 L 18 36 Z" fill="url(#mv_skin)"/> <!-- muscular arms bare -->
  <path d="M 40 26 C 42 34 44 40 42 42 L 38 36 Z" fill="url(#mv_skin)"/>
  <path d="M 16 26 L 14 32 L 18 30 Z" fill="url(#mv_shirt)"/> <!-- short sleeves -->
  <path d="M 40 26 L 42 32 L 38 30 Z" fill="url(#mv_shirt)"/>
  <!-- Heavy Apron -->
  <path d="M 22 38 C 28 40 34 38 34 38 C 36 46 36 56 32 60 L 24 60 C 20 56 20 46 22 38 Z" fill="url(#mv_apron)"/>
  <path d="M 22 38 L 22 30 L 24 30 L 24 38 Z" fill="#0b090a"/> <!-- strap left -->
  <path d="M 34 38 L 34 30 L 32 30 L 32 38 Z" fill="#0b090a"/> <!-- strap right -->
  <!-- Hands on waist -->
  <path d="M 14 42 C 16 46 20 46 22 44 Z" fill="url(#mv_skin)"/>
  <path d="M 42 42 C 40 46 36 46 34 44 Z" fill="url(#mv_skin)"/>
  <!-- Head & Towel bandana -->
  <path d="M 22 8 C 34 8 36 14 34 20 C 32 26 24 26 22 20 C 18 14 20 8 22 8 Z" fill="url(#mv_skin)"/>
  <!-- Bandana wiping sweat around forehead -->
  <path d="M 20 8 C 28 6 36 8 38 12 C 34 14 22 14 18 12 C 16 10 18 8 20 8 Z" fill="#edf2f4"/>
  <path d="M 38 12 C 42 16 40 20 38 22 C 36 18 36 14 38 12 Z" fill="#edf2f4"/> <!-- tie hanging -->
  <!-- Face Details -->
  <path d="M 24 14 Q 25 13 26 14 L 25 15 Z" fill="#4a3022"/>
  <path d="M 30 14 Q 31 13 32 14 L 31 15 Z" fill="#4a3022"/>
  <path d="M 23 12 Q 25 11 27 12" fill="none" stroke="#4a3022" stroke-width="1.6" stroke-linecap="round"/>
  <path d="M 29 12 Q 31 11 33 12" fill="none" stroke="#4a3022" stroke-width="1.6" stroke-linecap="round"/>
  <!-- Bushy beard -->
  <path d="M 24 18 C 28 16 32 18 34 20 C 32 24 24 24 22 20 Z" fill="#2b1a10"/>
  <path d="M 24 18 L 28 20 L 32 18 L 28 24 Z" fill="#4a3022"/>
</svg>"""
}

os.makedirs(base_dir, exist_ok=True)

for filename, content in npcs.items():
    path = os.path.join(base_dir, filename)
    with open(path, "w", encoding="utf-8") as f:
        f.write(content.strip())
    print(f"Generated {filename}")

print("All realistic HUB NPCs regenerated successfully!")
