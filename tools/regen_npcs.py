"""
Script to regenerate all NPC and dark-world enemy SVGs with improved visuals.
Run from the project root:  python tools/regen_npcs.py
"""

import os

BASE = os.path.join(os.path.dirname(__file__), "..")
HUB = os.path.join(BASE, "assets", "art", "hub")
DW  = os.path.join(BASE, "assets", "art", "darkworld_chars")

def w(path, content):
    with open(path, "w", encoding="utf-8") as f:
        f.write(content.strip())

# ─────────────────────────── HUB NPCs ───────────────────────────

w(os.path.join(HUB, "npc_oldman.svg"), """
<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80" shape-rendering="crispEdges">
  <ellipse cx="28" cy="77" rx="11" ry="3" fill="#000" opacity="0.15"/>
  <!-- White/grey hair -->
  <rect x="19" y="5" width="18" height="12" rx="3" fill="#d8d8d8"/>
  <rect x="17" y="8" width="6" height="10" rx="2" fill="#c8c8c8"/>
  <rect x="33" y="8" width="6" height="10" rx="2" fill="#c8c8c8"/>
  <rect x="21" y="6" width="14" height="1" fill="#bbb"/>
  <!-- Head -->
  <rect x="20" y="10" width="16" height="17" rx="3" fill="#ecc59e"/>
  <rect x="17" y="15" width="4" height="6" rx="1" fill="#ecc59e"/>
  <rect x="35" y="15" width="4" height="6" rx="1" fill="#ecc59e"/>
  <!-- Wrinkles -->
  <rect x="21" y="17" width="5" height="1" fill="#c8a070" opacity="0.6"/>
  <rect x="30" y="17" width="5" height="1" fill="#c8a070" opacity="0.6"/>
  <rect x="23" y="24" width="10" height="1" fill="#c8a070" opacity="0.4"/>
  <!-- Glasses -->
  <rect x="21" y="13" width="6" height="5" rx="1" fill="none" stroke="#5a4030" stroke-width="1"/>
  <rect x="29" y="13" width="6" height="5" rx="1" fill="none" stroke="#5a4030" stroke-width="1"/>
  <rect x="27" y="15" width="2" height="1" fill="#5a4030"/>
  <rect x="19" y="15" width="2" height="1" fill="#5a4030"/>
  <rect x="35" y="15" width="2" height="1" fill="#5a4030"/>
  <!-- Eyes -->
  <rect x="23" y="14" width="2" height="2" fill="#3a3030"/>
  <rect x="31" y="14" width="2" height="2" fill="#3a3030"/>
  <!-- Nose -->
  <rect x="26" y="18" width="4" height="3" rx="1" fill="#c8a060"/>
  <!-- Mouth -->
  <rect x="24" y="23" width="4" height="1" fill="#9a6040"/>
  <rect x="28" y="23" width="4" height="1" fill="#9a6040"/>
  <!-- Neck -->
  <rect x="24" y="27" width="8" height="3" fill="#ecc59e"/>
  <!-- Ao ba ba shirt (Vietnamese traditional) -->
  <rect x="26" y="30" width="4" height="6" fill="#4a7a38"/>
  <rect x="17" y="30" width="22" height="22" rx="2" fill="#5c8f4a"/>
  <rect x="24" y="30" width="4" height="6" fill="#507a40"/>
  <rect x="28" y="30" width="4" height="6" fill="#50803a"/>
  <rect x="27" y="37" width="2" height="2" rx="1" fill="#3a6028"/>
  <rect x="27" y="41" width="2" height="2" rx="1" fill="#3a6028"/>
  <rect x="30" y="36" width="6" height="7" rx="1" fill="#4a7a38"/>
  <!-- Sleeves -->
  <rect x="13" y="30" width="5" height="5" rx="1" fill="#5c8f4a"/>
  <rect x="38" y="30" width="5" height="5" rx="1" fill="#5c8f4a"/>
  <!-- Arms -->
  <rect x="12" y="35" width="6" height="14" rx="2" fill="#ecc59e"/>
  <rect x="38" y="35" width="6" height="14" rx="2" fill="#ecc59e"/>
  <!-- Cane -->
  <rect x="44" y="46" width="3" height="26" rx="1" fill="#8b6b4f"/>
  <rect x="40" y="46" width="10" height="3" rx="1" fill="#a07c5a"/>
  <rect x="44" y="72" width="6" height="2" rx="1" fill="#6a4a2a"/>
  <!-- Pants -->
  <rect x="19" y="52" width="8" height="18" rx="2" fill="#484848"/>
  <rect x="29" y="52" width="8" height="18" rx="2" fill="#484848"/>
  <rect x="26" y="54" width="2" height="14" fill="#383838"/>
  <!-- Shoes -->
  <rect x="17" y="68" width="12" height="5" rx="2" fill="#3a2a1a"/>
  <rect x="27" y="68" width="12" height="5" rx="2" fill="#3a2a1a"/>
</svg>
""")

# ─────────────────── DARK WORLD CHARS ───────────────────────────
# All use 48x64 viewBox, transparent background, improved detail

# HẺM NEON
w(os.path.join(DW, "hem_neon_blade.svg"), """
<svg width="48" height="64" viewBox="0 0 48 64" xmlns="http://www.w3.org/2000/svg" shape-rendering="crispEdges">
  <ellipse cx="24" cy="61" rx="10" ry="3" fill="#000" opacity="0.3"/>
  <!-- Spiky purple-tinted hair -->
  <rect x="16" y="3" width="16" height="8" rx="1" fill="#1a0a2e"/>
  <polygon points="17,3 19,0 21,3" fill="#2a0a48"/>
  <polygon points="21,3 23,0 25,3" fill="#8e22dd"/>
  <polygon points="25,3 27,0 29,3" fill="#2a0a48"/>
  <rect x="16" y="3" width="16" height="2" fill="#8e22dd" opacity="0.5"/>
  <!-- Head -->
  <circle cx="24" cy="13" r="8" fill="#f6c9a6"/>
  <!-- Eyebrows (fierce) -->
  <rect x="18" y="8" width="5" height="1" fill="#2a1a0a"/>
  <rect x="25" y="8" width="5" height="1" fill="#2a1a0a"/>
  <!-- Eyes with purple glow -->
  <rect x="18" y="9" width="5" height="4" rx="1" fill="#1a0a28"/>
  <rect x="25" y="9" width="5" height="4" rx="1" fill="#1a0a28"/>
  <circle cx="20" cy="11" r="1" fill="#bb66ff"/>
  <circle cx="27" cy="11" r="1" fill="#bb66ff"/>
  <rect x="19" y="9" width="1" height="1" fill="#eeddff" opacity="0.8"/>
  <rect x="26" y="9" width="1" height="1" fill="#eeddff" opacity="0.8"/>
  <!-- Scar -->
  <rect x="22" y="14" width="1" height="5" fill="#c05040"/>
  <!-- Smirk -->
  <rect x="20" y="19" width="6" height="1" fill="#8a3a28"/>
  <rect x="26" y="20" width="2" height="1" fill="#8a3a28"/>
  <!-- Neck -->
  <rect x="21" y="21" width="6" height="3" fill="#f6c9a6"/>
  <!-- Jacket (dark violet with neon trim) -->
  <rect x="11" y="22" width="26" height="20" rx="3" fill="#2d0a5a"/>
  <rect x="11" y="22" width="26" height="2" fill="#9922ee" opacity="0.7"/>
  <rect x="11" y="22" width="2" height="20" fill="#7711cc" opacity="0.5"/>
  <rect x="33" y="22" width="2" height="20" fill="#7711cc" opacity="0.5"/>
  <!-- Collar lapels -->
  <polygon points="22,22 16,28 20,22" fill="#3d1a6e"/>
  <polygon points="26,22 32,28 28,22" fill="#3d1a6e"/>
  <!-- Belt -->
  <rect x="11" y="38" width="26" height="3" fill="#4a0a7a"/>
  <rect x="21" y="38" width="6" height="3" fill="#6a2a9a"/>
  <!-- Arms + neon sleeves -->
  <rect x="5" y="22" width="7" height="5" rx="1" fill="#3d1a6e"/>
  <rect x="5" y="27" width="7" height="13" rx="2" fill="#f6c9a6"/>
  <rect x="36" y="22" width="7" height="5" rx="1" fill="#3d1a6e"/>
  <rect x="36" y="27" width="7" height="13" rx="2" fill="#f6c9a6"/>
  <!-- Sword (right hand) -->
  <rect x="40" y="14" width="3" height="30" rx="1" fill="#c8d8ef"/>
  <rect x="37" y="20" width="9" height="2" fill="#7a5a3a"/>
  <rect x="41" y="14" width="1" height="30" fill="#9ee8ff" opacity="0.5"/>
  <!-- Legs (dark with neon ankle trim) -->
  <rect x="13" y="42" width="9" height="17" rx="2" fill="#1a0e2a"/>
  <rect x="26" y="42" width="9" height="17" rx="2" fill="#1a0e2a"/>
  <rect x="13" y="42" width="9" height="2" fill="#bb66ff" opacity="0.4"/>
  <rect x="26" y="42" width="9" height="2" fill="#bb66ff" opacity="0.4"/>
  <!-- Boots -->
  <rect x="12" y="57" width="11" height="4" rx="1" fill="#0e0818"/>
  <rect x="25" y="57" width="11" height="4" rx="1" fill="#0e0818"/>
</svg>
""")

w(os.path.join(DW, "hem_neon_street.svg"), """
<svg width="48" height="64" viewBox="0 0 48 64" xmlns="http://www.w3.org/2000/svg" shape-rendering="crispEdges">
  <ellipse cx="24" cy="61" rx="10" ry="3" fill="#000" opacity="0.3"/>
  <!-- Mohawk hair -->
  <rect x="20" y="0" width="8" height="10" rx="1" fill="#2de1ff"/>
  <rect x="21" y="0" width="6" height="3" fill="#00b0cc"/>
  <rect x="16" y="4" width="5" height="7" rx="1" fill="#1d1030"/>
  <rect x="27" y="4" width="5" height="7" rx="1" fill="#1d1030"/>
  <!-- Head -->
  <circle cx="24" cy="13" r="8" fill="#ffd2b0"/>
  <!-- Eyebrows raised -->
  <rect x="18" y="8" width="4" height="1" fill="#1a1a1a"/>
  <rect x="26" y="8" width="4" height="1" fill="#1a1a1a"/>
  <!-- Eyes -->
  <rect x="18" y="9" width="4" height="4" rx="1" fill="#111"/>
  <rect x="26" y="9" width="4" height="4" rx="1" fill="#111"/>
  <rect x="19" y="9" width="1" height="1" fill="#fff"/>
  <rect x="27" y="9" width="1" height="1" fill="#fff"/>
  <!-- Nose ring -->
  <rect x="23" y="16" width="2" height="1" fill="#aaa"/>
  <!-- Grin -->
  <rect x="20" y="18" width="8" height="2" fill="#8a3030"/>
  <rect x="21" y="17" width="6" height="1" fill="#cc6060" opacity="0.5"/>
  <!-- Neck -->
  <rect x="21" y="21" width="6" height="3" fill="#ffd2b0"/>
  <!-- Neon jacket body -->
  <rect x="11" y="22" width="26" height="20" rx="3" fill="#6d2cff"/>
  <!-- Neon arms (different colours) -->
  <rect x="4" y="22" width="8" height="5" rx="1" fill="#2de1ff"/>
  <rect x="4" y="27" width="8" height="14" rx="2" fill="#1ab8d8"/>
  <rect x="36" y="22" width="8" height="5" rx="1" fill="#ff3c88"/>
  <rect x="36" y="27" width="8" height="14" rx="2" fill="#d82b6a"/>
  <!-- Jacket zipper -->
  <rect x="23" y="22" width="2" height="20" fill="#4a1aaa"/>
  <!-- Pants (dark) -->
  <rect x="13" y="42" width="9" height="17" rx="2" fill="#232533"/>
  <rect x="26" y="42" width="9" height="17" rx="2" fill="#232533"/>
  <!-- Neon stripe on pants -->
  <rect x="21" y="44" width="2" height="13" fill="#6d2cff" opacity="0.5"/>
  <rect x="24" y="44" width="2" height="13" fill="#6d2cff" opacity="0.5"/>
  <!-- Platform shoes -->
  <rect x="12" y="57" width="11" height="5" rx="2" fill="#111"/>
  <rect x="25" y="57" width="11" height="5" rx="2" fill="#111"/>
  <rect x="12" y="59" width="11" height="3" fill="#2de1ff" opacity="0.3"/>
  <rect x="25" y="59" width="11" height="3" fill="#ff3c88" opacity="0.3"/>
</svg>
""")

# KHO HÀNG
w(os.path.join(DW, "kho_hang_guard.svg"), """
<svg width="48" height="64" viewBox="0 0 48 64" xmlns="http://www.w3.org/2000/svg" shape-rendering="crispEdges">
  <ellipse cx="24" cy="61" rx="10" ry="3" fill="#000" opacity="0.3"/>
  <!-- Security helmet -->
  <rect x="14" y="1" width="20" height="12" rx="4" fill="#3a4a5a"/>
  <rect x="12" y="8" width="24" height="4" rx="1" fill="#2a3a4a"/>
  <rect x="18" y="3" width="12" height="3" fill="#4a5a6a"/>
  <!-- Head -->
  <circle cx="24" cy="14" r="8" fill="#f2c4a0"/>
  <!-- Stern eyes -->
  <rect x="18" y="11" width="5" height="3" rx="1" fill="#1a1a1a"/>
  <rect x="25" y="11" width="5" height="3" rx="1" fill="#1a1a1a"/>
  <rect x="19" y="11" width="1" height="1" fill="#fff"/>
  <rect x="26" y="11" width="1" height="1" fill="#fff"/>
  <!-- Eyebrows (stern) -->
  <rect x="18" y="10" width="5" height="1" fill="#3a2a1a"/>
  <rect x="25" y="10" width="5" height="1" fill="#3a2a1a"/>
  <!-- Nose + flat mouth -->
  <rect x="23" y="15" width="2" height="2" fill="#c89060"/>
  <rect x="21" y="18" width="6" height="1" fill="#8a5a3a"/>
  <!-- Neck -->
  <rect x="21" y="22" width="6" height="3" fill="#f2c4a0"/>
  <!-- Security vest/body armor -->
  <rect x="10" y="22" width="28" height="20" rx="3" fill="#4e6e87"/>
  <rect x="10" y="22" width="28" height="5" fill="#3a5566"/>
  <!-- Vest panels -->
  <rect x="12" y="27" width="10" height="12" rx="1" fill="#3a5870"/>
  <rect x="26" y="27" width="10" height="12" rx="1" fill="#3a5870"/>
  <!-- Badge -->
  <rect x="14" y="29" width="6" height="4" rx="1" fill="#f5c850"/>
  <rect x="15" y="30" width="4" height="2" fill="#ffe070"/>
  <!-- Arms (armored) -->
  <rect x="3" y="22" width="8" height="5" rx="1" fill="#3a5566"/>
  <rect x="3" y="27" width="8" height="14" rx="2" fill="#a2b8c9"/>
  <rect x="37" y="22" width="8" height="5" rx="1" fill="#3a5566"/>
  <rect x="37" y="27" width="8" height="14" rx="2" fill="#a2b8c9"/>
  <!-- Baton (right hand) -->
  <rect x="42" y="36" width="3" height="16" rx="1" fill="#2a2a2a"/>
  <rect x="40" y="34" width="7" height="4" rx="1" fill="#3a3a3a"/>
  <!-- Dark pants -->
  <rect x="13" y="42" width="9" height="17" rx="2" fill="#2a2c35"/>
  <rect x="26" y="42" width="9" height="17" rx="2" fill="#2a2c35"/>
  <!-- Boots -->
  <rect x="12" y="57" width="11" height="5" rx="1" fill="#1a1c22"/>
  <rect x="25" y="57" width="11" height="5" rx="1" fill="#1a1c22"/>
  <rect x="13" y="57" width="6" height="2" fill="#2a2e36"/>
</svg>
""")

w(os.path.join(DW, "kho_hang_loader.svg"), """
<svg width="48" height="64" viewBox="0 0 48 64" xmlns="http://www.w3.org/2000/svg" shape-rendering="crispEdges">
  <ellipse cx="24" cy="61" rx="10" ry="3" fill="#000" opacity="0.3"/>
  <!-- Hard hat (yellow) -->
  <rect x="13" y="1" width="22" height="12" rx="5" fill="#f0be56"/>
  <rect x="11" y="9" width="26" height="4" rx="1" fill="#d8a030"/>
  <rect x="16" y="3" width="16" height="4" fill="#f5d060"/>
  <!-- Head (with sweat/tan) -->
  <circle cx="24" cy="15" r="8" fill="#eec39e"/>
  <!-- Eyebrows (bushy) -->
  <rect x="18" y="11" width="5" height="2" fill="#4a2a10"/>
  <rect x="25" y="11" width="5" height="2" fill="#4a2a10"/>
  <!-- Eyes (focused) -->
  <rect x="18" y="13" width="5" height="3" rx="1" fill="#1a0a00"/>
  <rect x="25" y="13" width="5" height="3" rx="1" fill="#1a0a00"/>
  <rect x="19" y="13" width="1" height="1" fill="#fff"/>
  <rect x="26" y="13" width="1" height="1" fill="#fff"/>
  <!-- Sweat drop -->
  <rect x="16" y="15" width="2" height="3" rx="1" fill="#a0d0ee" opacity="0.7"/>
  <!-- Nose -->
  <rect x="23" y="17" width="2" height="2" fill="#c8905a"/>
  <!-- Mouth (effort) -->
  <rect x="20" y="20" width="3" height="2" fill="#a05030"/>
  <rect x="23" y="21" width="3" height="1" fill="#a05030"/>
  <!-- Neck -->
  <rect x="21" y="23" width="6" height="3" fill="#eec39e"/>
  <!-- Hi-vis vest (orange) -->
  <rect x="11" y="24" width="26" height="18" rx="3" fill="#b06f36"/>
  <rect x="11" y="24" width="26" height="4" fill="#f0be56"/>
  <rect x="11" y="36" width="26" height="4" fill="#f0be56"/>
  <!-- Vest centre -->
  <rect x="22" y="28" width="4" height="8" fill="#c88040"/>
  <!-- Arms (muscular) -->
  <rect x="3" y="24" width="9" height="5" rx="1" fill="#b06f36"/>
  <rect x="3" y="29" width="9" height="15" rx="2" fill="#eec39e"/>
  <rect x="36" y="24" width="9" height="5" rx="1" fill="#b06f36"/>
  <rect x="36" y="29" width="9" height="15" rx="2" fill="#eec39e"/>
  <!-- Hands + gloves -->
  <rect x="2" y="43" width="11" height="5" rx="1" fill="#4a3010"/>
  <rect x="35" y="43" width="11" height="5" rx="1" fill="#4a3010"/>
  <!-- Box being carried (left) -->
  <rect x="0" y="46" width="14" height="10" rx="1" fill="#8a6040"/>
  <rect x="1" y="47" width="12" height="8" fill="#9a7050" rx="1"/>
  <rect x="4" y="47" width="5" height="8" fill="#7a5030"/>
  <!-- Dark work pants -->
  <rect x="13" y="42" width="9" height="17" rx="2" fill="#332a24"/>
  <rect x="26" y="42" width="9" height="17" rx="2" fill="#332a24"/>
  <!-- Boots -->
  <rect x="12" y="57" width="11" height="5" rx="1" fill="#221810"/>
  <rect x="25" y="57" width="11" height="5" rx="1" fill="#221810"/>
  <rect x="13" y="57" width="6" height="2" fill="#3a2820"/>
</svg>
""")

# DOJO NGẦM
w(os.path.join(DW, "dojo_ngam_shadow.svg"), """
<svg width="48" height="64" viewBox="0 0 48 64" xmlns="http://www.w3.org/2000/svg" shape-rendering="crispEdges">
  <ellipse cx="24" cy="61" rx="10" ry="3" fill="#000" opacity="0.3"/>
  <!-- Hood/cowl -->
  <rect x="12" y="0" width="24" height="18" rx="6" fill="#1a1224"/>
  <rect x="14" y="2" width="20" height="14" rx="4" fill="#241830"/>
  <!-- Ninja mask (covers lower face) -->
  <rect x="15" y="14" width="18" height="8" rx="2" fill="#0e0a18"/>
  <!-- Head (narrow visible strip) -->
  <circle cx="24" cy="13" r="7" fill="#deb496"/>
  <!-- Glowing eyes (teal/white) -->
  <rect x="17" y="10" width="6" height="4" rx="1" fill="#0a1a2a"/>
  <rect x="25" y="10" width="6" height="4" rx="1" fill="#0a1a2a"/>
  <circle cx="20" cy="12" r="2" fill="#9ee6ff"/>
  <circle cx="28" cy="12" r="2" fill="#9ee6ff"/>
  <circle cx="20" cy="12" r="1" fill="#eef8ff"/>
  <circle cx="28" cy="12" r="1" fill="#eef8ff"/>
  <!-- Neck/collar -->
  <rect x="20" y="20" width="8" height="4" fill="#0e0a18"/>
  <!-- Dark gi/robe body -->
  <rect x="10" y="22" width="28" height="20" rx="3" fill="#1e1428"/>
  <!-- Robe folds -->
  <rect x="18" y="22" width="12" height="20" fill="#1a1022"/>
  <polygon points="22,22 16,30 20,22" fill="#150d1c"/>
  <polygon points="26,22 32,30 28,22" fill="#150d1c"/>
  <!-- Arm sleeves (wide ninja style) -->
  <rect x="3" y="22" width="9" height="18" rx="3" fill="#1e1428"/>
  <rect x="36" y="22" width="9" height="18" rx="3" fill="#1e1428"/>
  <!-- Hands with kunai -->
  <rect x="2" y="38" width="8" height="5" rx="1" fill="#deb496"/>
  <rect x="38" y="38" width="8" height="5" rx="1" fill="#deb496"/>
  <!-- Kunai (right hand) -->
  <rect x="43" y="22" width="2" height="18" rx="1" fill="#aab8cc"/>
  <polygon points="44,22 42,26 46,26" fill="#889aae"/>
  <rect x="42" y="32" width="4" height="2" fill="#6a7890"/>
  <!-- Sash/belt -->
  <rect x="10" y="38" width="28" height="4" fill="#2e1f3e"/>
  <!-- Dark trousers -->
  <rect x="13" y="42" width="9" height="17" rx="2" fill="#150f1f"/>
  <rect x="26" y="42" width="9" height="17" rx="2" fill="#150f1f"/>
  <!-- Silent tabi boots -->
  <rect x="12" y="57" width="11" height="5" rx="2" fill="#0a080e"/>
  <rect x="25" y="57" width="11" height="5" rx="2" fill="#0a080e"/>
</svg>
""")

w(os.path.join(DW, "dojo_ngam_swordsman.svg"), """
<svg width="48" height="64" viewBox="0 0 48 64" xmlns="http://www.w3.org/2000/svg" shape-rendering="crispEdges">
  <ellipse cx="24" cy="61" rx="10" ry="3" fill="#000" opacity="0.3"/>
  <!-- Hair (top knot) -->
  <rect x="16" y="1" width="16" height="6" rx="2" fill="#1a0a08"/>
  <rect x="20" y="0" width="8" height="4" rx="1" fill="#2a1010"/>
  <!-- Headband -->
  <rect x="14" y="6" width="20" height="4" rx="1" fill="#8a1020"/>
  <rect x="16" y="7" width="16" height="2" fill="#aa2030"/>
  <!-- Head -->
  <circle cx="24" cy="14" r="8" fill="#f0c09b"/>
  <!-- Scar on cheek -->
  <rect x="28" y="14" width="1" height="5" fill="#c05040"/>
  <!-- Stern eyebrows -->
  <rect x="17" y="9" width="6" height="2" fill="#2a1a08"/>
  <rect x="25" y="9" width="6" height="2" fill="#2a1a08"/>
  <!-- Eyes (determined) -->
  <rect x="17" y="11" width="6" height="4" rx="1" fill="#1a0a08"/>
  <rect x="25" y="11" width="6" height="4" rx="1" fill="#1a0a08"/>
  <rect x="18" y="11" width="1" height="1" fill="#fff"/>
  <rect x="26" y="11" width="1" height="1" fill="#fff"/>
  <!-- Nose + tight lips -->
  <rect x="23" y="16" width="2" height="2" fill="#c8906a"/>
  <rect x="21" y="19" width="6" height="1" fill="#8a4030"/>
  <!-- Neck -->
  <rect x="21" y="22" width="6" height="3" fill="#f0c09b"/>
  <!-- Gi/kimono body (dark purple) -->
  <rect x="10" y="22" width="28" height="20" rx="3" fill="#3f2a4a"/>
  <!-- Gi collar -->
  <polygon points="22,22 14,30 20,22" fill="#2e1a38"/>
  <polygon points="26,22 34,30 28,22" fill="#2e1a38"/>
  <rect x="21" y="22" width="6" height="14" fill="#2e1a38"/>
  <!-- Gi detail bands -->
  <rect x="10" y="36" width="28" height="3" fill="#2e1a38"/>
  <!-- Obi/sash (belt) -->
  <rect x="10" y="36" width="28" height="5" fill="#6a2a10"/>
  <!-- Arms -->
  <rect x="3" y="22" width="8" height="5" rx="1" fill="#3f2a4a"/>
  <rect x="3" y="27" width="8" height="14" rx="2" fill="#f0c09b"/>
  <rect x="37" y="22" width="8" height="5" rx="1" fill="#3f2a4a"/>
  <rect x="37" y="27" width="8" height="14" rx="2" fill="#f0c09b"/>
  <!-- Katana (right side held) -->
  <rect x="37" y="8" width="3" height="36" rx="1" fill="#c8d4e8"/>
  <rect x="34" y="16" width="9" height="3" fill="#6a4a20"/>
  <rect x="36" y="18" width="5" height="1" fill="#8a6a30"/>
  <rect x="38" y="8" width="1" height="36" fill="#e0ecff" opacity="0.5"/>
  <!-- Dark hakama trousers -->
  <rect x="12" y="41" width="10" height="18" rx="2" fill="#1e1428"/>
  <rect x="26" y="41" width="10" height="18" rx="2" fill="#1e1428"/>
  <rect x="21" y="43" width="6" height="14" fill="#1a1024"/>
  <!-- Tabi boots -->
  <rect x="11" y="57" width="12" height="5" rx="2" fill="#0e0a14"/>
  <rect x="25" y="57" width="12" height="5" rx="2" fill="#0e0a14"/>
</svg>
""")

# SÒNG BÀI
w(os.path.join(DW, "song_bai_roulette.svg"), """
<svg width="48" height="64" viewBox="0 0 48 64" xmlns="http://www.w3.org/2000/svg" shape-rendering="crispEdges">
  <ellipse cx="24" cy="61" rx="10" ry="3" fill="#000" opacity="0.3"/>
  <!-- Slicked-back hair -->
  <rect x="16" y="3" width="16" height="9" rx="2" fill="#1a0a00"/>
  <rect x="17" y="3" width="14" height="3" fill="#2a1a0a"/>
  <!-- Dealer visor (green) -->
  <rect x="13" y="8" width="22" height="5" rx="2" fill="#1a6a30"/>
  <rect x="13" y="10" width="22" height="2" fill="#22883e" opacity="0.6"/>
  <!-- Head -->
  <circle cx="24" cy="15" r="8" fill="#efc4a3"/>
  <!-- Eyebrows (professional) -->
  <rect x="18" y="11" width="5" height="1" fill="#3a2010"/>
  <rect x="25" y="11" width="5" height="1" fill="#3a2010"/>
  <!-- Eyes -->
  <rect x="18" y="12" width="5" height="4" rx="1" fill="#1f1010"/>
  <rect x="25" y="12" width="5" height="4" rx="1" fill="#1f1010"/>
  <rect x="19" y="12" width="1" height="1" fill="#fff"/>
  <rect x="26" y="12" width="1" height="1" fill="#fff"/>
  <!-- Suave smile -->
  <rect x="20" y="20" width="8" height="2" fill="#8a3030"/>
  <rect x="21" y="19" width="6" height="1" fill="#cc8080" opacity="0.4"/>
  <!-- Neck + shirt collar -->
  <rect x="21" y="23" width="6" height="3" fill="#efc4a3"/>
  <!-- Bow tie -->
  <polygon points="21,26 24,28 21,30" fill="#cc2030"/>
  <polygon points="27,26 24,28 27,30" fill="#cc2030"/>
  <rect x="23" y="27" width="2" height="2" fill="#aa1020"/>
  <!-- White shirt -->
  <rect x="11" y="24" width="26" height="18" rx="3" fill="#f0f0f0"/>
  <!-- Shirt buttons -->
  <rect x="23" y="29" width="2" height="2" rx="1" fill="#ccc"/>
  <rect x="23" y="33" width="2" height="2" rx="1" fill="#ccc"/>
  <rect x="23" y="37" width="2" height="2" rx="1" fill="#ccc"/>
  <!-- Suspenders -->
  <rect x="16" y="24" width="3" height="18" fill="#cc9920"/>
  <rect x="29" y="24" width="3" height="18" fill="#cc9920"/>
  <!-- Arm + sleeve cufflinks -->
  <rect x="3" y="24" width="9" height="5" rx="1" fill="#f0f0f0"/>
  <rect x="3" y="29" width="9" height="13" rx="2" fill="#efc4a3"/>
  <rect x="36" y="24" width="9" height="5" rx="1" fill="#f0f0f0"/>
  <rect x="36" y="29" width="9" height="13" rx="2" fill="#efc4a3"/>
  <!-- Cufflinks -->
  <rect x="3" y="40" width="9" height="3" fill="#cc9920"/>
  <rect x="36" y="40" width="9" height="3" fill="#cc9920"/>
  <!-- Cards fan (left hand) -->
  <rect x="0" y="38" width="5" height="10" rx="1" fill="#f5f5f5"/>
  <rect x="3" y="37" width="5" height="10" rx="1" fill="#f5f0f0"/>
  <rect x="6" y="36" width="5" height="10" rx="1" fill="#f0f5f5"/>
  <rect x="1" y="42" width="3" height="4" fill="#cc2030" opacity="0.6"/>
  <!-- Dark trousers -->
  <rect x="13" y="42" width="9" height="17" rx="2" fill="#1f1a2d"/>
  <rect x="26" y="42" width="9" height="17" rx="2" fill="#1f1a2d"/>
  <!-- Dress shoes -->
  <rect x="12" y="57" width="11" height="5" rx="2" fill="#0f0c18"/>
  <rect x="25" y="57" width="11" height="5" rx="2" fill="#0f0c18"/>
  <rect x="13" y="57" width="7" height="2" fill="#2a2438"/>
</svg>
""")

w(os.path.join(DW, "song_bai_suit.svg"), """
<svg width="48" height="64" viewBox="0 0 48 64" xmlns="http://www.w3.org/2000/svg" shape-rendering="crispEdges">
  <ellipse cx="24" cy="61" rx="10" ry="3" fill="#000" opacity="0.3"/>
  <!-- Slicked hair + fedora-style brim -->
  <rect x="12" y="4" width="24" height="5" rx="1" fill="#1a1a2e"/>
  <rect x="14" y="1" width="20" height="7" rx="3" fill="#242840"/>
  <rect x="16" y="2" width="16" height="4" fill="#2e3450"/>
  <!-- Head -->
  <circle cx="24" cy="14" r="8" fill="#f2c8aa"/>
  <!-- Eyebrows (smug) -->
  <rect x="17" y="10" width="6" height="1" fill="#1a1020"/>
  <rect x="25" y="10" width="4" height="2" fill="#1a1020"/>
  <!-- Eyes (half-lidded) -->
  <rect x="17" y="11" width="6" height="3" rx="1" fill="#111"/>
  <rect x="25" y="11" width="5" height="3" rx="1" fill="#111"/>
  <rect x="18" y="11" width="1" height="1" fill="#fff"/>
  <rect x="26" y="11" width="1" height="1" fill="#fff"/>
  <!-- Smug half-smile -->
  <rect x="21" y="18" width="5" height="1" fill="#8a3a28"/>
  <rect x="26" y="17" width="2" height="2" fill="#8a3a28"/>
  <!-- Neck -->
  <rect x="21" y="22" width="6" height="3" fill="#f2c8aa"/>
  <!-- Red tie -->
  <polygon points="24,24 22,34 24,42 26,34" fill="#c93245"/>
  <polygon points="21,24 24,28 27,24" fill="#e04050"/>
  <!-- Black suit -->
  <rect x="10" y="24" width="28" height="18" rx="3" fill="#1a1a2a"/>
  <!-- Suit lapels -->
  <polygon points="22,24 12,32 18,24" fill="#252540"/>
  <polygon points="26,24 36,32 30,24" fill="#252540"/>
  <!-- Shirt (white) centre strip -->
  <rect x="21" y="24" width="6" height="18" fill="#f0f0f0"/>
  <!-- Jacket buttons -->
  <rect x="22" y="38" width="4" height="3" rx="1" fill="#1a1a2a"/>
  <!-- Arms -->
  <rect x="2" y="24" width="9" height="5" rx="1" fill="#1a1a2a"/>
  <rect x="2" y="29" width="9" height="13" rx="2" fill="#f2c8aa"/>
  <rect x="37" y="24" width="9" height="5" rx="1" fill="#1a1a2a"/>
  <rect x="37" y="29" width="9" height="13" rx="2" fill="#f2c8aa"/>
  <!-- Cufflink -->
  <rect x="3" y="40" width="7" height="2" fill="#f5d060"/>
  <rect x="38" y="40" width="7" height="2" fill="#f5d060"/>
  <!-- Gold ring (right hand) -->
  <rect x="41" y="42" width="4" height="2" fill="#d4a820"/>
  <!-- Dark trousers -->
  <rect x="13" y="42" width="9" height="17" rx="2" fill="#141422"/>
  <rect x="26" y="42" width="9" height="17" rx="2" fill="#141422"/>
  <!-- Dress shoes -->
  <rect x="12" y="57" width="11" height="5" rx="2" fill="#0a0812"/>
  <rect x="25" y="57" width="11" height="5" rx="2" fill="#0a0812"/>
  <rect x="13" y="57" width="7" height="2" fill="#1c1828"/>
</svg>
""")

# BẾN CẢNG ĐEN
w(os.path.join(DW, "ben_cang_docker.svg"), """
<svg width="48" height="64" viewBox="0 0 48 64" xmlns="http://www.w3.org/2000/svg" shape-rendering="crispEdges">
  <ellipse cx="24" cy="61" rx="10" ry="3" fill="#000" opacity="0.3"/>
  <!-- Beanie hat -->
  <rect x="14" y="2" width="20" height="11" rx="4" fill="#2a3a4a"/>
  <rect x="12" y="9" width="24" height="4" rx="1" fill="#1c2a38"/>
  <rect x="16" y="3" width="16" height="4" fill="#3a4a5a"/>
  <!-- Head -->
  <circle cx="24" cy="15" r="8" fill="#eec29c"/>
  <!-- Stubble -->
  <rect x="17" y="20" width="14" height="3" fill="#333a28" opacity="0.3"/>
  <!-- Eyebrows (heavy) -->
  <rect x="17" y="10" width="6" height="2" fill="#2a2010"/>
  <rect x="25" y="10" width="6" height="2" fill="#2a2010"/>
  <!-- Eyes (tough) -->
  <rect x="17" y="12" width="6" height="4" rx="1" fill="#1a1008"/>
  <rect x="25" y="12" width="6" height="4" rx="1" fill="#1a1008"/>
  <rect x="18" y="12" width="1" height="1" fill="#fff"/>
  <rect x="26" y="12" width="1" height="1" fill="#fff"/>
  <!-- Nose (big) -->
  <rect x="22" y="17" width="4" height="3" rx="1" fill="#c89060"/>
  <!-- Grimace -->
  <rect x="20" y="21" width="8" height="1" fill="#7a3a28"/>
  <!-- Neck + tattoo -->
  <rect x="21" y="23" width="6" height="3" fill="#eec29c"/>
  <rect x="22" y="23" width="4" height="3" fill="#6688aa" opacity="0.4"/>
  <!-- Open flannel shirt -->
  <rect x="10" y="24" width="28" height="18" rx="3" fill="#2d5b73"/>
  <!-- Flannel plaid lines -->
  <rect x="16" y="24" width="2" height="18" fill="#357095" opacity="0.5"/>
  <rect x="22" y="24" width="2" height="18" fill="#357095" opacity="0.5"/>
  <rect x="28" y="24" width="2" height="18" fill="#357095" opacity="0.5"/>
  <rect x="10" y="28" width="28" height="2" fill="#357095" opacity="0.3"/>
  <rect x="10" y="34" width="28" height="2" fill="#357095" opacity="0.3"/>
  <!-- Tattoo arm markings -->
  <rect x="2" y="24" width="9" height="5" rx="1" fill="#2d5b73"/>
  <rect x="2" y="29" width="9" height="13" rx="2" fill="#88bdd7"/>
  <!-- Tattoo lines on left arm -->
  <rect x="3" y="31" width="7" height="1" fill="#5599bb" opacity="0.6"/>
  <rect x="3" y="34" width="7" height="1" fill="#5599bb" opacity="0.6"/>
  <rect x="37" y="24" width="9" height="5" rx="1" fill="#2d5b73"/>
  <rect x="37" y="29" width="9" height="13" rx="2" fill="#88bdd7"/>
  <!-- Chain (right hand) -->
  <rect x="43" y="32" width="3" height="20" rx="1" fill="#8899aa"/>
  <rect x="41" y="32" width="5" height="2" rx="1" fill="#aabbcc"/>
  <rect x="41" y="36" width="5" height="2" rx="1" fill="#aabbcc"/>
  <rect x="41" y="40" width="5" height="2" rx="1" fill="#aabbcc"/>
  <rect x="43" y="50" width="5" height="4" rx="1" fill="#6a7a88"/>
  <!-- Work pants (dirty) -->
  <rect x="13" y="42" width="9" height="17" rx="2" fill="#212a32"/>
  <rect x="26" y="42" width="9" height="17" rx="2" fill="#212a32"/>
  <!-- Worn patches -->
  <rect x="14" y="50" width="6" height="4" rx="1" fill="#2e3a42"/>
  <!-- Heavy boots -->
  <rect x="12" y="57" width="12" height="5" rx="1" fill="#1a1612"/>
  <rect x="25" y="57" width="12" height="5" rx="1" fill="#1a1612"/>
  <rect x="12" y="57" width="12" height="2" fill="#282422"/>
</svg>
""")

w(os.path.join(DW, "ben_cang_sniper.svg"), """
<svg width="48" height="64" viewBox="0 0 48 64" xmlns="http://www.w3.org/2000/svg" shape-rendering="crispEdges">
  <ellipse cx="24" cy="61" rx="10" ry="3" fill="#000" opacity="0.3"/>
  <!-- Tactical cap -->
  <rect x="13" y="3" width="22" height="10" rx="3" fill="#384848"/>
  <rect x="11" y="9" width="26" height="4" rx="1" fill="#283838"/>
  <rect x="16" y="4" width="16" height="4" fill="#485858"/>
  <!-- Night vision goggles (pushed up) -->
  <rect x="15" y="7" width="18" height="6" rx="2" fill="#1a2828"/>
  <circle cx="20" cy="10" r="3" fill="#0a1818"/>
  <circle cx="28" cy="10" r="3" fill="#0a1818"/>
  <circle cx="20" cy="10" r="1" fill="#00ee88" opacity="0.8"/>
  <circle cx="28" cy="10" r="1" fill="#00ee88" opacity="0.8"/>
  <!-- Head -->
  <circle cx="24" cy="16" r="7" fill="#e9be9a"/>
  <!-- Focused eyes -->
  <rect x="18" y="12" width="6" height="3" rx="1" fill="#1a1010"/>
  <rect x="25" y="12" width="5" height="3" rx="1" fill="#1a1010"/>
  <rect x="19" y="12" width="1" height="1" fill="#fff"/>
  <rect x="26" y="12" width="1" height="1" fill="#fff"/>
  <!-- Nose + concentration frown -->
  <rect x="23" y="16" width="2" height="2" fill="#c09060"/>
  <rect x="19" y="20" width="10" height="1" fill="#8a5030"/>
  <!-- Neck + balaclava edge -->
  <rect x="20" y="23" width="8" height="3" fill="#384848"/>
  <!-- Balaclava/tactical mask covers chin -->
  <rect x="17" y="19" width="14" height="5" rx="2" fill="#283838"/>
  <!-- Tactical vest -->
  <rect x="10" y="24" width="28" height="18" rx="3" fill="#48677e"/>
  <!-- Vest pockets -->
  <rect x="12" y="26" width="8" height="6" rx="1" fill="#3a5566"/>
  <rect x="28" y="26" width="8" height="6" rx="1" fill="#3a5566"/>
  <rect x="12" y="34" width="8" height="5" rx="1" fill="#3a5566"/>
  <rect x="28" y="34" width="8" height="5" rx="1" fill="#3a5566"/>
  <!-- Arms -->
  <rect x="2" y="24" width="9" height="5" rx="1" fill="#48677e"/>
  <rect x="2" y="29" width="9" height="13" rx="2" fill="#c7d0db"/>
  <rect x="37" y="24" width="9" height="5" rx="1" fill="#48677e"/>
  <rect x="37" y="29" width="9" height="13" rx="2" fill="#c7d0db"/>
  <!-- Sniper rifle (resting right) -->
  <rect x="34" y="18" width="14" height="4" rx="1" fill="#2a3030"/>
  <rect x="39" y="14" width="4" height="12" rx="1" fill="#1e2828"/>
  <rect x="44" y="20" width="4" height="2" rx="1" fill="#c7d0db"/>
  <!-- Scope -->
  <rect x="40" y="13" width="8" height="3" rx="1" fill="#3a4848"/>
  <rect x="42" y="14" width="4" height="1" fill="#00ee88" opacity="0.6"/>
  <!-- Tactical pants -->
  <rect x="13" y="42" width="9" height="17" rx="2" fill="#202830"/>
  <rect x="26" y="42" width="9" height="17" rx="2" fill="#202830"/>
  <!-- Cargo pocket -->
  <rect x="14" y="46" width="6" height="6" rx="1" fill="#2a3440"/>
  <!-- Boots -->
  <rect x="12" y="57" width="11" height="5" rx="1" fill="#161c20"/>
  <rect x="25" y="57" width="11" height="5" rx="1" fill="#161c20"/>
</svg>
""")

# PHỐ BẢO KÊ
w(os.path.join(DW, "pho_bao_ke_collector.svg"), """
<svg width="48" height="64" viewBox="0 0 48 64" xmlns="http://www.w3.org/2000/svg" shape-rendering="crispEdges">
  <ellipse cx="24" cy="61" rx="10" ry="3" fill="#000" opacity="0.3"/>
  <!-- Slicked back hair -->
  <rect x="14" y="3" width="20" height="9" rx="3" fill="#1a0800"/>
  <rect x="16" y="3" width="16" height="5" fill="#2a1000"/>
  <!-- Sunglasses -->
  <rect x="15" y="11" width="8" height="5" rx="2" fill="#0a0808"/>
  <rect x="25" y="11" width="8" height="5" rx="2" fill="#0a0808"/>
  <rect x="23" y="13" width="2" height="1" fill="#333"/>
  <rect x="13" y="13" width="2" height="1" fill="#333"/>
  <rect x="33" y="13" width="2" height="1" fill="#333"/>
  <!-- Head -->
  <circle cx="24" cy="14" r="8" fill="#efc3a0"/>
  <!-- Smirk (visible below sunnies) -->
  <rect x="20" y="19" width="6" height="1" fill="#9a4030"/>
  <rect x="26" y="18" width="2" height="2" fill="#9a4030"/>
  <!-- Neck -->
  <rect x="21" y="22" width="6" height="3" fill="#efc3a0"/>
  <!-- Gold chain necklace -->
  <rect x="16" y="22" width="16" height="2" rx="1" fill="#d9b65b"/>
  <rect x="22" y="24" width="4" height="4" rx="1" fill="#d9b65b"/>
  <!-- Track jacket (red/dark) -->
  <rect x="10" y="24" width="28" height="18" rx="3" fill="#7a2f2d"/>
  <!-- Jacket stripes -->
  <rect x="10" y="24" width="4" height="18" fill="#9a3f3d"/>
  <rect x="34" y="24" width="4" height="18" fill="#9a3f3d"/>
  <!-- Jacket collar -->
  <rect x="20" y="24" width="8" height="5" rx="1" fill="#5a1f1d"/>
  <!-- Jacket zipper -->
  <rect x="23" y="26" width="2" height="16" fill="#aa5050"/>
  <!-- Arms -->
  <rect x="2" y="24" width="9" height="5" rx="1" fill="#9a3f3d"/>
  <rect x="2" y="29" width="9" height="13" rx="2" fill="#efc3a0"/>
  <rect x="37" y="24" width="9" height="5" rx="1" fill="#9a3f3d"/>
  <rect x="37" y="29" width="9" height="13" rx="2" fill="#efc3a0"/>
  <!-- Money roll (left hand) -->
  <rect x="0" y="40" width="12" height="6" rx="1" fill="#3a8840"/>
  <rect x="1" y="41" width="10" height="4" fill="#50a050" rx="1"/>
  <rect x="2" y="42" width="8" height="2" fill="#3a8840"/>
  <!-- Dark tracksuit pants -->
  <rect x="13" y="42" width="9" height="17" rx="2" fill="#2f1f1f"/>
  <rect x="26" y="42" width="9" height="17" rx="2" fill="#2f1f1f"/>
  <!-- Side stripes on pants -->
  <rect x="13" y="42" width="2" height="17" fill="#3f2f2f"/>
  <rect x="33" y="42" width="2" height="17" fill="#3f2f2f"/>
  <!-- Sneakers -->
  <rect x="12" y="57" width="11" height="5" rx="2" fill="#f0f0f0"/>
  <rect x="25" y="57" width="11" height="5" rx="2" fill="#f0f0f0"/>
  <rect x="12" y="57" width="11" height="2" fill="#e0e0e0"/>
  <rect x="25" y="57" width="11" height="2" fill="#e0e0e0"/>
</svg>
""")

w(os.path.join(DW, "pho_bao_ke_runner.svg"), """
<svg width="48" height="64" viewBox="0 0 48 64" xmlns="http://www.w3.org/2000/svg" shape-rendering="crispEdges">
  <ellipse cx="24" cy="61" rx="10" ry="3" fill="#000" opacity="0.3"/>
  <!-- Backward cap -->
  <rect x="14" y="4" width="20" height="9" rx="3" fill="#7a2030"/>
  <rect x="12" y="10" width="8" height="3" rx="1" fill="#6a1020"/>
  <rect x="16" y="5" width="16" height="4" fill="#8a3040"/>
  <!-- Head -->
  <circle cx="24" cy="15" r="8" fill="#e8bd9c"/>
  <!-- Alert eyes (running/lookout) -->
  <rect x="18" y="11" width="5" height="4" rx="1" fill="#111"/>
  <rect x="25" y="11" width="5" height="4" rx="1" fill="#111"/>
  <rect x="19" y="11" width="1" height="1" fill="#fff"/>
  <rect x="26" y="11" width="1" height="1" fill="#fff"/>
  <!-- High eyebrows (watchful) -->
  <rect x="17" y="10" width="6" height="1" fill="#2a1800"/>
  <rect x="25" y="10" width="6" height="1" fill="#2a1800"/>
  <!-- Nose + open mouth (running) -->
  <rect x="22" y="17" width="4" height="2" rx="1" fill="#c8905a"/>
  <rect x="21" y="20" width="6" height="2" fill="#8a3a20"/>
  <rect x="22" y="21" width="4" height="1" fill="#c06050" opacity="0.5"/>
  <!-- Neck -->
  <rect x="21" y="23" width="6" height="3" fill="#e8bd9c"/>
  <!-- Hoodie (dark with front pouch) -->
  <rect x="10" y="24" width="28" height="18" rx="3" fill="#934138"/>
  <!-- Hoodie strings -->
  <rect x="22" y="26" width="2" height="10" fill="#7a2a28"/>
  <rect x="24" y="26" width="2" height="10" fill="#7a2a28"/>
  <!-- Hoodie pocket -->
  <rect x="16" y="36" width="16" height="6" rx="1" fill="#7a2a28"/>
  <!-- Hood behind head -->
  <rect x="12" y="20" width="24" height="6" rx="3" fill="#7a2a28"/>
  <!-- Arms (one pumping) -->
  <rect x="2" y="24" width="9" height="5" rx="1" fill="#934138"/>
  <rect x="2" y="29" width="9" height="10" rx="2" fill="#e8bd9c"/>
  <!-- Left arm raised (running) -->
  <polygon points="3,24 10,20 14,26 7,30" fill="#7a2a28"/>
  <rect x="2" y="18" width="9" height="10" rx="2" fill="#e8bd9c"/>
  <rect x="37" y="24" width="9" height="5" rx="1" fill="#934138"/>
  <rect x="37" y="29" width="9" height="13" rx="2" fill="#e8bd9c"/>
  <!-- Track pants -->
  <rect x="13" y="42" width="9" height="17" rx="2" fill="#2d2120"/>
  <rect x="26" y="42" width="9" height="17" rx="2" fill="#2d2120"/>
  <!-- Stripe on pants -->
  <rect x="21" y="42" width="2" height="17" fill="#f07b52" opacity="0.5"/>
  <rect x="25" y="42" width="2" height="17" fill="#f07b52" opacity="0.5"/>
  <!-- Running shoes -->
  <rect x="12" y="57" width="11" height="5" rx="2" fill="#f07b52"/>
  <rect x="25" y="57" width="11" height="5" rx="2" fill="#f07b52"/>
  <rect x="14" y="57" width="7" height="2" fill="#ff9a70"/>
  <rect x="27" y="57" width="7" height="2" fill="#ff9a70"/>
</svg>
""")

# CHỢ ĐÊM MAFIA
w(os.path.join(DW, "cho_dem_mask.svg"), """
<svg width="48" height="64" viewBox="0 0 48 64" xmlns="http://www.w3.org/2000/svg" shape-rendering="crispEdges">
  <ellipse cx="24" cy="61" rx="10" ry="3" fill="#000" opacity="0.3"/>
  <!-- Dark hood/cloak over head -->
  <rect x="10" y="0" width="28" height="22" rx="6" fill="#1e1228"/>
  <rect x="13" y="2" width="22" height="18" rx="4" fill="#251630"/>
  <!-- Oni/demon mask (white & red) -->
  <rect x="15" y="8" width="18" height="14" rx="3" fill="#f0eeee"/>
  <!-- Mask horns -->
  <polygon points="17,8 14,2 20,6" fill="#cc2020"/>
  <polygon points="31,8 34,2 28,6" fill="#cc2020"/>
  <!-- Mask eyes (hollow, glowing) -->
  <rect x="17" y="11" width="5" height="4" rx="1" fill="#1a0a08"/>
  <rect x="26" y="11" width="5" height="4" rx="1" fill="#1a0a08"/>
  <rect x="18" y="12" width="3" height="2" fill="#ff3010" opacity="0.8"/>
  <rect x="27" y="12" width="3" height="2" fill="#ff3010" opacity="0.8"/>
  <!-- Mask mouth (toothy grin markings) -->
  <rect x="18" y="17" width="12" height="2" fill="#cc1010"/>
  <rect x="19" y="16" width="2" height="3" fill="#f0eeee"/>
  <rect x="22" y="16" width="2" height="3" fill="#f0eeee"/>
  <rect x="25" y="16" width="2" height="3" fill="#f0eeee"/>
  <!-- Dark cloak body -->
  <rect x="8" y="22" width="32" height="20" rx="3" fill="#1a0e28"/>
  <!-- Cloak folds -->
  <rect x="16" y="22" width="16" height="20" fill="#1e1230"/>
  <polygon points="20,22 10,36 16,22" fill="#160c22"/>
  <polygon points="28,22 38,36 32,22" fill="#160c22"/>
  <!-- Arms (wide sleeves) -->
  <rect x="2" y="22" width="10" height="18" rx="4" fill="#1a0e28"/>
  <rect x="36" y="22" width="10" height="18" rx="4" fill="#1a0e28"/>
  <!-- Hands (holding lantern left, dagger right) -->
  <rect x="1" y="38" width="9" height="6" rx="1" fill="#d8b050"/>
  <rect x="3" y="36" width="5" height="10" rx="1" fill="#e8c060"/>
  <circle cx="5" cy="40" r="3" fill="#fff8a0" opacity="0.8"/>
  <rect x="38" y="37" width="3" height="12" rx="1" fill="#aab8cc"/>
  <polygon points="39,37 38,41 40,41" fill="#8898aa"/>
  <!-- Sash -->
  <rect x="8" y="38" width="32" height="4" fill="#2a1a38"/>
  <!-- Dark trousers -->
  <rect x="14" y="42" width="8" height="17" rx="2" fill="#100c18"/>
  <rect x="26" y="42" width="8" height="17" rx="2" fill="#100c18"/>
  <!-- Boots (silent) -->
  <rect x="13" y="57" width="10" height="5" rx="2" fill="#0a0810"/>
  <rect x="25" y="57" width="10" height="5" rx="2" fill="#0a0810"/>
</svg>
""")

w(os.path.join(DW, "cho_dem_vendor.svg"), """
<svg width="48" height="64" viewBox="0 0 48 64" xmlns="http://www.w3.org/2000/svg" shape-rendering="crispEdges">
  <ellipse cx="24" cy="61" rx="10" ry="3" fill="#000" opacity="0.3"/>
  <!-- Dark nón lá (Vietnamese conical hat, shadowy) -->
  <polygon points="24,0 7,14 41,14" fill="#2a2018"/>
  <polygon points="24,1 9,13 39,13" fill="#3a3020"/>
  <rect x="19" y="12" width="10" height="2" fill="#1e1810"/>
  <!-- Head -->
  <circle cx="24" cy="16" r="8" fill="#f0c7a5"/>
  <!-- Hooded shadow obscures top half of face -->
  <rect x="14" y="12" width="20" height="8" rx="2" fill="#2a2010" opacity="0.5"/>
  <!-- Shadowed eyes (visible but sinister) -->
  <rect x="18" y="14" width="5" height="3" rx="1" fill="#0a0808"/>
  <rect x="25" y="14" width="5" height="3" rx="1" fill="#0a0808"/>
  <rect x="19" y="14" width="1" height="1" fill="#fff" opacity="0.6"/>
  <rect x="26" y="14" width="1" height="1" fill="#fff" opacity="0.6"/>
  <!-- Suspicious smile -->
  <rect x="21" y="20" width="3" height="1" fill="#8a4030"/>
  <rect x="24" y="19" width="2" height="2" fill="#8a4030"/>
  <rect x="26" y="20" width="2" height="1" fill="#8a4030"/>
  <!-- Wrinkles (old vendor) -->
  <rect x="19" y="22" width="3" height="1" fill="#c89070" opacity="0.4"/>
  <rect x="26" y="22" width="3" height="1" fill="#c89070" opacity="0.4"/>
  <!-- Neck -->
  <rect x="21" y="24" width="6" height="2" fill="#f0c7a5"/>
  <!-- Dark cloak/vest over shirt -->
  <rect x="10" y="24" width="28" height="18" rx="3" fill="#553172"/>
  <!-- Inner shirt (darker) -->
  <rect x="16" y="24" width="16" height="18" fill="#3a2050"/>
  <!-- Collar -->
  <polygon points="22,24 16,30 20,24" fill="#4a2860"/>
  <polygon points="26,24 32,30 28,24" fill="#4a2860"/>
  <!-- Mysterious bag/satchel markings -->
  <rect x="12" y="30" width="6" height="8" rx="1" fill="#442266"/>
  <rect x="13" y="31" width="4" height="6" fill="#3a1a58" rx="1"/>
  <circle cx="15" cy="34" r="2" fill="#cc66ff" opacity="0.5"/>
  <!-- Arms -->
  <rect x="2" y="24" width="9" height="5" rx="1" fill="#553172"/>
  <rect x="2" y="29" width="9" height="12" rx="2" fill="#c06be0"/>
  <rect x="37" y="24" width="9" height="5" rx="1" fill="#553172"/>
  <rect x="37" y="29" width="9" height="12" rx="2" fill="#c06be0"/>
  <!-- Potion/vial (right hand) -->
  <rect x="39" y="38" width="5" height="8" rx="2" fill="#99ff66"/>
  <rect x="40" y="36" width="3" height="4" rx="1" fill="#6aaa44"/>
  <circle cx="41" cy="42" r="2" fill="#ccff88" opacity="0.7"/>
  <!-- Dark trousers -->
  <rect x="14" y="42" width="8" height="17" rx="2" fill="#272032"/>
  <rect x="26" y="42" width="8" height="17" rx="2" fill="#272032"/>
  <!-- Boots -->
  <rect x="13" y="57" width="10" height="5" rx="2" fill="#1a1424"/>
  <rect x="25" y="57" width="10" height="5" rx="2" fill="#1a1424"/>
</svg>
""")

# THÁNH ĐỊA YAKUZA
w(os.path.join(DW, "thanh_dia_kunoichi.svg"), """
<svg width="48" height="64" viewBox="0 0 48 64" xmlns="http://www.w3.org/2000/svg" shape-rendering="crispEdges">
  <ellipse cx="24" cy="61" rx="10" ry="3" fill="#000" opacity="0.3"/>
  <!-- Hair (tight bun + side strands) -->
  <rect x="16" y="2" width="16" height="8" rx="3" fill="#1a0a0a"/>
  <rect x="20" y="1" width="8" height="4" rx="2" fill="#2a1010"/>
  <rect x="14" y="6" width="4" height="10" rx="1" fill="#1a0a0a"/>
  <rect x="30" y="6" width="4" height="10" rx="1" fill="#1a0a0a"/>
  <!-- Ninja headband (purple) -->
  <rect x="14" y="9" width="20" height="4" rx="1" fill="#6a1a8a"/>
  <rect x="16" y="10" width="16" height="2" fill="#8a2aaa"/>
  <!-- Headband knot tails -->
  <rect x="32" y="9" width="4" height="8" rx="1" fill="#6a1a8a"/>
  <!-- Head -->
  <circle cx="24" cy="16" r="7" fill="#e7bd9f"/>
  <!-- Ninja mask covers lower face -->
  <rect x="16" y="18" width="16" height="6" rx="2" fill="#3f234f"/>
  <!-- Fierce eyes -->
  <rect x="17" y="12" width="6" height="4" rx="1" fill="#1a0818"/>
  <rect x="25" y="12" width="6" height="4" rx="1" fill="#1a0818"/>
  <circle cx="20" cy="14" r="1" fill="#f5f7ff"/>
  <circle cx="28" cy="14" r="1" fill="#f5f7ff"/>
  <rect x="17" y="11" width="6" height="1" fill="#2a1020"/>
  <rect x="25" y="11" width="6" height="1" fill="#2a1020"/>
  <!-- Neck -->
  <rect x="21" y="23" width="6" height="2" fill="#e7bd9f"/>
  <!-- Ninja outfit (purple, body-fitting) -->
  <rect x="11" y="24" width="26" height="18" rx="3" fill="#3f234f"/>
  <!-- Chest wraps/armour detail -->
  <rect x="17" y="24" width="14" height="6" fill="#2e1a3e"/>
  <!-- Kunai holsters on body -->
  <rect x="11" y="30" width="5" height="10" rx="1" fill="#2e1a3e"/>
  <rect x="32" y="30" width="5" height="10" rx="1" fill="#2e1a3e"/>
  <!-- Sash -->
  <rect x="11" y="38" width="26" height="4" fill="#5a1a7a"/>
  <!-- Arms (slim ninja) -->
  <rect x="3" y="24" width="9" height="5" rx="1" fill="#3f234f"/>
  <rect x="3" y="29" width="9" height="11" rx="2" fill="#e7bd9f"/>
  <rect x="36" y="24" width="9" height="5" rx="1" fill="#3f234f"/>
  <rect x="36" y="29" width="9" height="11" rx="2" fill="#e7bd9f"/>
  <!-- Shuriken (left hand) -->
  <polygon points="5,38 8,34 11,38 8,42" fill="#aab8cc"/>
  <polygon points="4,36 8,34 8,38 4,40" fill="#c0ccdd" opacity="0.7"/>
  <!-- Kunai (right hand) -->
  <rect x="37" y="36" width="3" height="14" rx="1" fill="#aab8cc"/>
  <polygon points="38,36 37,40 39,40" fill="#889aae"/>
  <rect x="36" y="44" width="5" height="2" fill="#7a6a50"/>
  <!-- Tight dark trousers -->
  <rect x="14" y="42" width="8" height="17" rx="2" fill="#2a1838"/>
  <rect x="26" y="42" width="8" height="17" rx="2" fill="#2a1838"/>
  <!-- Tabi boots -->
  <rect x="13" y="57" width="10" height="5" rx="2" fill="#180e22"/>
  <rect x="25" y="57" width="10" height="5" rx="2" fill="#180e22"/>
</svg>
""")

w(os.path.join(DW, "thanh_dia_ronin.svg"), """
<svg width="48" height="64" viewBox="0 0 48 64" xmlns="http://www.w3.org/2000/svg" shape-rendering="crispEdges">
  <ellipse cx="24" cy="61" rx="10" ry="3" fill="#000" opacity="0.3"/>
  <!-- Top-knot hair (ronin, unkempt) -->
  <rect x="18" y="1" width="12" height="9" rx="3" fill="#1a0a08"/>
  <rect x="20" y="0" width="8" height="5" rx="2" fill="#2a1410"/>
  <rect x="14" y="5" width="6" height="12" rx="2" fill="#1a0a08"/>
  <rect x="28" y="5" width="6" height="12" rx="2" fill="#1a0a08"/>
  <!-- Messy hair strands -->
  <rect x="12" y="8" width="3" height="6" rx="1" fill="#2a1010"/>
  <rect x="33" y="8" width="3" height="6" rx="1" fill="#2a1010"/>
  <!-- Head -->
  <circle cx="24" cy="15" r="8" fill="#f0c5a3"/>
  <!-- Scar across bridge of nose -->
  <rect x="20" y="13" width="8" height="1" fill="#c05040"/>
  <!-- Battle-worn eyebrows -->
  <rect x="17" y="10" width="6" height="2" fill="#2a1408"/>
  <rect x="25" y="10" width="5" height="2" fill="#2a1408"/>
  <!-- Eyes (weary but sharp) -->
  <rect x="17" y="12" width="6" height="4" rx="1" fill="#1a0808"/>
  <rect x="25" y="12" width="5" height="4" rx="1" fill="#1a0808"/>
  <rect x="18" y="12" width="1" height="1" fill="#fff"/>
  <rect x="26" y="12" width="1" height="1" fill="#fff"/>
  <!-- Weathered nose -->
  <rect x="23" y="17" width="2" height="3" rx="1" fill="#c89060"/>
  <!-- Stern tight lips -->
  <rect x="20" y="21" width="8" height="1" fill="#8a3828"/>
  <!-- Neck -->
  <rect x="21" y="23" width="6" height="3" fill="#f0c5a3"/>
  <!-- Worn kimono/haori jacket (torn edges) -->
  <rect x="10" y="24" width="28" height="18" rx="3" fill="#5a2d2a"/>
  <!-- Kimono collar/lapels -->
  <polygon points="22,24 12,34 18,24" fill="#4a1e1a"/>
  <polygon points="26,24 36,34 30,24" fill="#4a1e1a"/>
  <rect x="20" y="24" width="8" height="18" fill="#4a1e1a"/>
  <!-- Torn/frayed hem detail -->
  <polygon points="10,40 14,42 10,44" fill="#4a1e1a"/>
  <polygon points="38,40 34,42 38,44" fill="#4a1e1a"/>
  <!-- Worn sash (obi) -->
  <rect x="10" y="38" width="28" height="4" fill="#6a3010"/>
  <rect x="20" y="38" width="8" height="4" fill="#8a4020"/>
  <!-- Arms (weathered) -->
  <rect x="2" y="24" width="9" height="5" rx="1" fill="#5a2d2a"/>
  <rect x="2" y="29" width="9" height="13" rx="2" fill="#f0c5a3"/>
  <rect x="37" y="24" width="9" height="5" rx="1" fill="#5a2d2a"/>
  <rect x="37" y="29" width="9" height="13" rx="2" fill="#f0c5a3"/>
  <!-- Battle scars/tattoo on left arm -->
  <rect x="3" y="32" width="7" height="1" fill="#8899bb" opacity="0.5"/>
  <rect x="3" y="35" width="5" height="1" fill="#8899bb" opacity="0.4"/>
  <!-- Katana (right side, sheathed) -->
  <rect x="36" y="16" width="3" height="40" rx="1" fill="#c8d4e8"/>
  <rect x="33" y="22" width="9" height="3" fill="#5a3a10"/>
  <rect x="35" y="24" width="5" height="1" fill="#7a5a20"/>
  <rect x="37" y="16" width="1" height="40" fill="#e0ecff" opacity="0.4"/>
  <!-- Dark worn trousers (hakama) -->
  <rect x="13" y="42" width="10" height="17" rx="2" fill="#1e1218"/>
  <rect x="25" y="42" width="10" height="17" rx="2" fill="#1e1218"/>
  <rect x="21" y="44" width="6" height="13" fill="#180e14"/>
  <!-- Tabi boots -->
  <rect x="12" y="57" width="12" height="5" rx="2" fill="#0e0810"/>
  <rect x="25" y="57" width="12" height="5" rx="2" fill="#0e0810"/>
</svg>
""")

print("All NPC SVG files regenerated successfully!")
print(f"Hub NPCs: {HUB}")
print(f"Dark world chars: {DW}")
