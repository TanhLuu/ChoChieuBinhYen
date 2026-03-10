import os

svg_base = '<svg width="56" height="72" viewBox="0 0 56 72" xmlns="http://www.w3.org/2000/svg">'
svg_end = '</svg>'

bosses = {
    'boss_ben_cang.svg': '''
  <ellipse cx="28" cy="68" rx="16" ry="4" fill="#000" opacity="0.3"/>
  <rect x="18" y="44" width="8" height="24" rx="2" fill="#2c3e50"/>
  <rect x="30" y="44" width="8" height="24" rx="2" fill="#2c3e50"/>
  <rect x="16" y="62" width="10" height="8" rx="2" fill="#3b332b"/>
  <rect x="30" y="62" width="10" height="8" rx="2" fill="#3b332b"/>
  <rect x="12" y="24" width="32" height="24" rx="6" fill="#1f425b"/>
  <rect x="12" y="24" width="32" height="10" fill="#2980b9"/>
  <rect x="4" y="28" width="12" height="20" rx="4" fill="#f1c40f"/>
  <rect x="40" y="28" width="12" height="20" rx="4" fill="#f1c40f"/>
  <circle cx="28" cy="14" r="10" fill="#e0ac82"/>
  <rect x="22" y="20" width="12" height="6" fill="#34495e"/>
  <rect x="24" y="10" width="8" height="2" fill="#000"/>
  <rect x="21" y="4" width="14" height="6" rx="2" fill="#2c3e50"/>
''',
    'boss_cho_dem.svg': '''
  <ellipse cx="28" cy="68" rx="14" ry="4" fill="#000" opacity="0.4"/>
  <rect x="20" y="46" width="6" height="20" fill="#1a1c23"/>
  <rect x="30" y="46" width="6" height="20" fill="#1a1c23"/>
  <path d="M12 24 L44 24 L48 56 L8 56 Z" fill="#342142"/>
  <path d="M22 24 L28 40 L34 24 Z" fill="#1a1a1a"/>
  <rect x="8" y="28" width="8" height="18" rx="2" fill="#2c1b38"/>
  <rect x="40" y="28" width="8" height="18" rx="2" fill="#2c1b38"/>
  <circle cx="28" cy="14" r="9" fill="#cbbfa6"/>
  <rect x="22" y="10" width="12" height="4" fill="#ff0044" opacity="0.8"/>
  <rect x="20" y="4" width="16" height="6" fill="#111"/>
  <rect x="16" y="8" width="24" height="2" fill="#111"/>
''',
    'boss_dojo_master.svg': '''
  <ellipse cx="28" cy="68" rx="14" ry="4" fill="#000" opacity="0.3"/>
  <rect x="18" y="44" width="20" height="22" fill="#383838"/>
  <rect x="16" y="64" width="10" height="4" fill="#8c7356"/>
  <rect x="30" y="64" width="10" height="4" fill="#8c7356"/>
  <path d="M14 26 L42 26 L38 48 L18 48 Z" fill="#e8e8e8"/>
  <path d="M28 26 L20 44 L36 44 Z" fill="#222"/>
  <rect x="14" y="42" width="28" height="4" fill="#222"/>
  <rect x="10" y="30" width="8" height="14" fill="#e8e8e8"/>
  <rect x="38" y="30" width="8" height="14" fill="#e8e8e8"/>
  <circle cx="28" cy="14" r="9" fill="#e8cfa6"/>
  <path d="M20 18 Q28 26 36 18 Z" fill="#fff"/>
  <rect x="22" y="10" width="4" height="2" fill="#fff"/>
  <rect x="30" y="10" width="4" height="2" fill="#fff"/>
''',
    'boss_kho_hang.svg': '''
  <ellipse cx="28" cy="68" rx="16" ry="4" fill="#000" opacity="0.3"/>
  <rect x="18" y="46" width="8" height="22" fill="#4a5568"/>
  <rect x="30" y="46" width="8" height="22" fill="#4a5568"/>
  <rect x="16" y="64" width="12" height="6" rx="1" fill="#2d3748"/>
  <rect x="28" y="64" width="12" height="6" rx="1" fill="#2d3748"/>
  <rect x="14" y="24" width="28" height="22" rx="4" fill="#e28743"/>
  <rect x="14" y="34" width="28" height="4" fill="#e2e8f0"/>
  <rect x="6" y="28" width="10" height="18" rx="3" fill="#e28743"/>
  <rect x="34" y="26" width="20" height="8" rx="2" fill="#a0aec0"/>
  <circle cx="28" cy="14" r="10" fill="#d6a98b"/>
  <path d="M18 10 Q28 0 38 10 Z" fill="#ecc94b"/>
  <rect x="16" y="10" width="24" height="2" fill="#ecc94b"/>
  <rect x="22" y="14" width="12" height="4" fill="#2d3748"/>
''',
    'boss_neon_overlord.svg': '''
  <ellipse cx="28" cy="68" rx="14" ry="4" fill="#000" opacity="0.4"/>
  <rect x="18" y="48" width="8" height="20" fill="#1a202c"/>
  <rect x="30" y="48" width="8" height="20" fill="#1a202c"/>
  <rect x="20" y="52" width="4" height="12" fill="#00ffcc"/>
  <rect x="32" y="52" width="4" height="12" fill="#ff00ed"/>
  <rect x="14" y="24" width="28" height="24" rx="4" fill="#2d3748"/>
  <path d="M14 28 L28 40 L42 28 Z" fill="#00ffcc"/>
  <rect x="8" y="28" width="8" height="18" rx="2" fill="#1a202c"/>
  <rect x="10" y="32" width="4" height="10" fill="#00ffcc"/>
  <rect x="40" y="28" width="8" height="18" rx="2" fill="#1a202c"/>
  <rect x="42" y="32" width="4" height="10" fill="#ff00ed"/>
  <circle cx="28" cy="14" r="9" fill="#ffb8b8"/>
  <rect x="20" y="10" width="16" height="6" rx="2" fill="#ff00ed"/>
  <rect x="24" y="4" width="8" height="6" fill="#00ffcc"/>
''',
    'boss_pho_bao_ke.svg': '''
  <ellipse cx="28" cy="68" rx="14" ry="4" fill="#000" opacity="0.3"/>
  <rect x="18" y="46" width="8" height="22" fill="#2d3748"/>
  <rect x="30" y="46" width="8" height="22" fill="#2d3748"/>
  <rect x="16" y="66" width="10" height="4" fill="#1a202c"/>
  <rect x="30" y="66" width="10" height="4" fill="#1a202c"/>
  <rect x="14" y="24" width="28" height="24" rx="4" fill="#4a5568"/>
  <path d="M22 24 L28 38 L34 24 Z" fill="#cbd5e0"/>
  <rect x="26" y="28" width="4" height="14" fill="#c53030"/>
  <rect x="6" y="28" width="10" height="16" rx="2" fill="#4a5568"/>
  <rect x="40" y="28" width="10" height="16" rx="2" fill="#4a5568"/>
  <circle cx="28" cy="14" r="9" fill="#f6ad55"/>
  <rect x="18" y="4" width="20" height="6" fill="#1a202c"/>
  <rect x="14" y="8" width="28" height="2" fill="#1a202c"/>
  <rect x="24" y="16" width="8" height="2" fill="#718096"/>
''',
    'boss_song_bai.svg': '''
  <ellipse cx="28" cy="68" rx="12" ry="4" fill="#000" opacity="0.3"/>
  <rect x="20" y="46" width="6" height="22" fill="#1a202c"/>
  <rect x="30" y="46" width="6" height="22" fill="#1a202c"/>
  <rect x="16" y="66" width="10" height="4" fill="#e2e8f0"/>
  <rect x="30" y="66" width="10" height="4" fill="#e2e8f0"/>
  <rect x="16" y="24" width="24" height="24" rx="2" fill="#2d3748"/>
  <path d="M22 24 L28 40 L34 24 Z" fill="#fff"/>
  <polygon points="28,32 24,36 28,40 32,36" fill="#e53e3e"/>
  <rect x="8" y="28" width="8" height="18" fill="#2d3748"/>
  <rect x="40" y="28" width="8" height="18" fill="#2d3748"/>
  <rect x="6" y="40" width="8" height="10" fill="#fff"/>
  <circle cx="10" cy="45" r="2" fill="#e53e3e"/>
  <circle cx="28" cy="14" r="9" fill="#fbd38d"/>
  <path d="M19 14 Q28 6 37 14 Z" fill="#1a202c"/>
  <rect x="22" y="10" width="12" height="4" rx="2" fill="#1a202c"/>
''',
    'boss_yakuza_oyabun.svg': '''
  <ellipse cx="28" cy="68" rx="14" ry="4" fill="#000" opacity="0.3"/>
  <rect x="18" y="46" width="20" height="20" fill="#2d3748"/>
  <rect x="16" y="66" width="8" height="4" fill="#1a202c"/>
  <rect x="32" y="66" width="8" height="4" fill="#1a202c"/>
  <rect x="14" y="24" width="28" height="22" fill="#f6ad55"/>
  <path d="M14 24 Q28 40 42 24 Z" fill="#2d3748"/>
  <circle cx="20" cy="30" r="3" fill="#c53030"/>
  <circle cx="36" cy="30" r="3" fill="#c53030"/>
  <path d="M14 36 L28 46 L42 36 Z" fill="#2d3748"/>
  <rect x="8" y="28" width="8" height="18" fill="#f6ad55"/>
  <rect x="40" y="28" width="8" height="18" fill="#f6ad55"/>
  <rect x="44" y="20" width="4" height="30" fill="#a0aec0"/>
  <circle cx="28" cy="14" r="9" fill="#f6ad55"/>
  <rect x="20" y="8" width="16" height="4" fill="#1a202c"/>
  <rect x="22" y="12" width="12" height="2" fill="#718096"/>
'''
}

for name, content in bosses.items():
    path = os.path.join('assets', 'art', 'darkworld_chars', name)
    with open(path, 'w', encoding='utf-8') as f:
        f.write(svg_base + content + svg_end)

print("Boss SVGs updated!")
