import os

base_dir = r"c:\Study\FPT\Ky7\PRU213\New folder\PheJourney\assets\art\hub"

npcs = {
    "npc_customer.svg": '''<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80" shape-rendering="geometricPrecision">
  <ellipse cx="28" cy="77" rx="14" ry="4" fill="#000" opacity="0.2"/>
  <!-- Thanh niên mặc áo thun, quần đùi (T-shirt & Shorts) -->
  <rect x="22" y="27" width="12" height="18" fill="#e0e0e0" rx="2" />
  <rect x="18" y="27" width="6" height="10" fill="#e0e0e0" rx="2" />
  <rect x="32" y="27" width="6" height="10" fill="#e0e0e0" rx="2" />
  
  <!-- Quần đùi -->
  <rect x="22" y="45" width="12" height="12" fill="#5c6bc0" />
  <!-- Chân -->
  <rect x="23" y="57" width="4" height="15" fill="#f2c89b" />
  <rect x="29" y="57" width="4" height="15" fill="#f2c89b" />
  <!-- Dép tông (Tổ ong) -->
  <rect x="21" y="72" width="6" height="3" fill="#ffca28" />
  <path d="M 24 72 L 24 69 L 26 72" fill="none" stroke="#e53935" stroke-width="1.5" />
  <rect x="29" y="72" width="6" height="3" fill="#ffca28" />
  <path d="M 32 72 L 32 69 L 34 72" fill="none" stroke="#e53935" stroke-width="1.5" />
  
  <!-- Tay -->
  <rect x="18" y="37" width="3" height="14" fill="#f2c89b" rx="1" />
  <rect x="35" y="37" width="3" height="14" fill="#f2c89b" rx="1" />
  
  <!-- Đầu -->
  <rect x="20" y="11" width="16" height="16" fill="#f2c89b" rx="4" />
  <rect x="20" y="8" width="16" height="4" fill="#111" rx="1" />
  <rect x="18" y="12" width="2" height="4" fill="#111" />
  
  <!-- Mắt xăm xoi -->
  <rect x="23" y="18" width="3" height="2" fill="#111" />
  <rect x="30" y="18" width="3" height="2" fill="#111" />
</svg>''',

    "npc_female_city.svg": '''<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80" shape-rendering="geometricPrecision">
  <ellipse cx="28" cy="77" rx="12" ry="4" fill="#000" opacity="0.2"/>
  <!-- Áo dài cách tân -->
  <path d="M 24 26 L 32 26 L 36 60 L 20 60 Z" fill="#ab47bc" />
  <!-- Quần ống rộng -->
  <rect x="22" y="60" width="5" height="12" fill="#fff" />
  <rect x="29" y="60" width="5" height="12" fill="#fff" />

  <!-- Chân mang giày -->
  <rect x="23" y="72" width="3" height="5" fill="#f44336" />
  <rect x="30" y="72" width="3" height="5" fill="#f44336" />
  
  <!-- Đầu -->
  <rect x="20" y="12" width="16" height="14" fill="#ffe0b2" rx="4" />
  <!-- Tóc dài búi thả -->
  <rect x="18" y="10" width="20" height="25" fill="#2e1b15" rx="4"/>
  <rect x="20" y="14" width="16" height="12" fill="#ffe0b2" />
  
  <!-- Mắt xếch -->
  <rect x="23" y="18" width="2" height="2" fill="#111" />
  <rect x="31" y="18" width="2" height="2" fill="#111" />
  <rect x="25" y="23" width="6" height="2" fill="#e57373" />
  <circle cx="28" cy="24" r="1.5" fill="#d32f2f" />
  
  <!-- Vai/tay -->
  <rect x="19" y="26" width="4" height="15" fill="#ab47bc" rx="2" />
  <rect x="33" y="26" width="4" height="15" fill="#ab47bc" rx="2" />
  <rect x="19.5" y="41" width="3" height="9" fill="#ffe0b2" rx="1" />
  <rect x="33.5" y="41" width="3" height="9" fill="#ffe0b2" rx="1" />
  
  <!-- Túi mây tre đan xách tay -->
  <circle cx="36" cy="50" r="5" fill="#ffca28" stroke="#ff8f00" stroke-width="1.5" />
</svg>''',

    "npc_female_tea.svg": '''<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80" shape-rendering="geometricPrecision">
  <ellipse cx="28" cy="77" rx="15" ry="5" fill="#000" opacity="0.25"/>
  <!-- Cô bán trà đá (ngồi ghế nhựa xanh) -->
  <path d="M 20 60 L 36 60 L 38 68 L 18 68 Z" fill="#29b6f6" />
  <rect x="18" y="68" width="2" height="5" fill="#0288d1" />
  <rect x="36" y="68" width="2" height="5" fill="#0288d1" />
  
  <!-- Áo hoa thị mộc nhạt đồ ngủ mặc ở nhà -->
  <rect x="21" y="32" width="14" height="18" fill="#ffd54f" rx="3" />
  <circle cx="24" cy="38" r="1.5" fill="#f57f17" />
  <circle cx="30" cy="45" r="1.5" fill="#f57f17" />
  <circle cx="26" cy="48" r="1.5" fill="#f57f17" />
  
  <!-- Quần họa tiết -->
  <rect x="22" y="50" width="12" height="12" fill="#8d6e63" />
  
  <!-- Chân cong -->
  <rect x="23" y="62" width="10" height="12" fill="#d7ccc8" />
  <rect x="21" y="74" width="14" height="3" fill="#111" rx="1"/>

  <!-- Đầu -->
  <rect x="20" y="16" width="16" height="16" fill="#d7ccc8" rx="4" />
  <!-- Tóc búi tỏi dùng kẹp càng cua -->
  <circle cx="28" cy="12" r="6" fill="#222" />
  <rect x="26" y="10" width="4" height="3" fill="#e53935" />
  <rect x="20" y="14" width="16" height="5" fill="#222" rx="1" />
  
  <!-- Chấm nốt ruồi -->
  <circle cx="23" cy="26" r="1" fill="#4e342e" />

  <rect x="23" y="22" width="2" height="2" fill="#111" />
  <rect x="31" y="22" width="2" height="2" fill="#111" />
  
  <rect x="20" y="36" width="4" height="12" fill="#d7ccc8" rx="1" />
  <rect x="32" y="36" width="4" height="12" fill="#d7ccc8" rx="1" />
  
  <!-- Cầm quạt nan -->
  <path d="M 33 46 Q 42 35 48 40 L 40 50 Z" fill="#9ccc65" stroke="#7cb342" stroke-width="1" />
</svg>''',

    "npc_female_vendor.svg": '''<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80" shape-rendering="geometricPrecision">
  <ellipse cx="28" cy="77" rx="14" ry="4" fill="#000" opacity="0.2"/>
  <!-- Nón lá -->
  <!-- Thêm độ ngả của nón -->
  <path d="M 10 18 C 28 8 28 8 46 18 C 28 24 28 24 10 18 Z" fill="#fff59d" stroke="#fbc02d" stroke-width="1" />
  <path d="M 28 2 L 10 18 C 28 24 28 24 46 18 Z" fill="#fff9c4" />
  
  <!-- Quai nón -->
  <path d="M 16 18 Q 28 30 40 18" fill="none" stroke="#ab47bc" stroke-width="1.5" />

  <!-- Đầu (Che bớt bởi nón) -->
  <rect x="20" y="14" width="16" height="11" fill="#d7ccc8" rx="3" />
  <rect x="23" y="19" width="3" height="1.5" fill="#111" />
  <rect x="30" y="19" width="3" height="1.5" fill="#111" />

  <!-- Áo bà ba nâu/hồng nhạt -->
  <path d="M 22 25 L 34 25 L 36 50 L 20 50 Z" fill="#795548" />
  <rect x="20" y="26" width="16" height="6" fill="#795548" rx="2" />
  <line x1="28" y1="25" x2="28" y2="50" stroke="#5d4037" stroke-width="1" />
  <!-- Cúc áo -->
  <circle cx="28" cy="30" r="1" fill="#3e2723" />
  <circle cx="28" cy="36" r="1" fill="#3e2723" />
  <circle cx="28" cy="42" r="1" fill="#3e2723" />
  
  <!-- Quần ống rộng đen cạp cao -->
  <rect x="21" y="50" width="14" height="22" fill="#212121" />
  <line x1="28" y1="55" x2="28" y2="72" stroke="#424242" stroke-width="1" />

  <!-- Chân -->
  <rect x="22" y="72" width="4" height="5" fill="#d7ccc8" />
  <rect x="30" y="72" width="4" height="5" fill="#d7ccc8" />
  <!-- Guốc mộc -->
  <path d="M 22 77 L 27 77 L 27 75 Q 24 74 22 75 Z" fill="#8d6e63" />
  <path d="M 30 77 L 35 77 L 35 75 Q 32 74 30 75 Z" fill="#8d6e63" />

  <!-- Tay cầm túi rau -->
  <rect x="18" y="26" width="4" height="20" fill="#795548" rx="1" />
  <rect x="34" y="26" width="4" height="20" fill="#795548" rx="1" />
  <rect x="18" y="46" width="3" height="6" fill="#d7ccc8" rx="1" />
  <rect x="35" y="46" width="3" height="6" fill="#d7ccc8" rx="1" />
  
  <!-- Túi lưới đi chợ -->
  <path d="M 14 52 L 24 52 L 22 62 L 16 62 Z" fill="#8bc34a" opacity="0.8" />
  <line x1="16" y1="52" x2="22" y2="62" stroke="#558b2f" stroke-width="0.5" />
  <line x1="22" y1="52" x2="16" y2="62" stroke="#558b2f" stroke-width="0.5" />
</svg>''',

    "npc_oldman.svg": '''<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80" shape-rendering="geometricPrecision">
  <ellipse cx="28" cy="77" rx="12" ry="4" fill="#000" opacity="0.2"/>
  
  <!-- Đầu (Hói, móm mém xíu) -->
  <rect x="20" y="10" width="16" height="16" fill="#d7ccc8" rx="4" />
  <!-- Tóc bạc lơ phơ 2 bên -->
  <path d="M 17 14 Q 16 20 20 22" fill="none" stroke="#bdbdbd" stroke-width="3" stroke-linecap="round" />
  <path d="M 39 14 Q 40 20 36 22" fill="none" stroke="#bdbdbd" stroke-width="3" stroke-linecap="round" />
  
  <!-- Trán nhăn, mắt nhắm nghiền nhâm nhi điếu cày -->
  <line x1="22" y1="13" x2="34" y2="13" stroke="#a1887f" stroke-width="1" />
  <line x1="23" y1="18" x2="26" y2="18" stroke="#5d4037" stroke-width="1.5" />
  <line x1="30" y1="18" x2="33" y2="18" stroke="#5d4037" stroke-width="1.5" />
  <!-- Râu mép lởm chởm -->
  <rect x="24" y="21" width="8" height="2" fill="#bdbdbd" />
  
  <!-- Ông chú mặc áo sơ mi hở bụng -->
  <rect x="22" y="27" width="12" height="18" fill="#fff" rx="2" />
  <line x1="28" y1="27" x2="28" y2="35" stroke="#ccc" stroke-width="1" />
  <circle cx="28" cy="30" r="1" fill="#757575" />
  <!-- Bụng bia -->
  <path d="M 21 35 C 21 48 35 48 35 35 Z" fill="#d7ccc8" />
  <circle cx="28" cy="42" r="1" fill="#a1887f" />
  <!-- Ta áo bung ra -->
  <path d="M 21 35 L 18 45 L 23 45 Z" fill="#fff" />
  <path d="M 35 35 L 38 45 L 33 45 Z" fill="#fff" />
  
  <!-- Quần xà lỏn (boxers) kẻ sọc cạp thun -->
  <rect x="21" y="47" width="14" height="16" fill="#80cbc4" />
  <line x1="24" y1="47" x2="24" y2="63" stroke="#00838f" stroke-width="1.5" />
  <line x1="32" y1="47" x2="32" y2="63" stroke="#00838f" stroke-width="1.5" />
  
  <!-- Chân khẳng khiu -->
  <rect x="23" y="63" width="3" height="13" fill="#d7ccc8" />
  <rect x="30" y="63" width="3" height="13" fill="#d7ccc8" />
  <rect x="21" y="74" width="6" height="3" fill="#5d4037" />
  <rect x="29" y="74" width="6" height="3" fill="#5d4037" />

  <!-- Tay -->
  <rect x="18" y="26" width="3" height="18" fill="#d7ccc8" rx="1.5" />
  <rect x="35" y="26" width="3" height="18" fill="#d7ccc8" rx="1.5" />
  
  <!-- Điếu cày -->
  <path d="M 40 45 L 30 24" stroke="#ffcc80" stroke-width="3" stroke-linecap="round" />
  <!-- Nõ điếu -->
  <circle cx="36" cy="37" r="2.5" fill="#5d4037" />
  <circle cx="36" cy="35" r="1.5" fill="#f44336" />
</svg>''',

    "npc_vendor.svg": '''<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80" shape-rendering="geometricPrecision">
  <ellipse cx="28" cy="77" rx="14" ry="4" fill="#000" opacity="0.2"/>
  <!-- Chú bán hàng mặc áo ba lỗ trắng, quần âu gập gấu, vắt khăn rằn -->
  
  <!-- Tay gân guốc sậm màu nắng -->
  <rect x="17" y="27" width="4" height="20" fill="#a1887f" rx="2" transform="rotate(15 17 27)" />
  <rect x="35" y="27" width="4" height="20" fill="#a1887f" rx="2" transform="rotate(-15 35 27)" />

  <!-- Áo ba lỗ (Tank top) đang xắn mồ hôi -->
  <rect x="22" y="26" width="12" height="18" fill="#fafafa" rx="2" />
  <path d="M 22 26 Q 28 32 34 26" fill="#a1887f" />
  
  <!-- Khăn rằn vắt cổ chéo thân -->
  <path d="M 21 26 L 31 38 L 33 36 L 25 26" fill="#e0e0e0" />
  <path d="M 22 27 L 30 37 M 24 26 L 32 35 M 21 28 L 29 38" stroke="#424242" stroke-width="0.5" stroke-dasharray="1 1" />

  <!-- Quần vải đen thô -->
  <rect x="22" y="44" width="12" height="25" fill="#263238" />
  <!-- Xắn gấu xộc xệch -->
  <rect x="21" y="67" width="6" height="3" fill="#455a64" />
  <rect x="29" y="66" width="6" height="4" fill="#455a64" />
  
  <!-- Chân đất -->
  <rect x="23" y="70" width="3" height="6" fill="#a1887f" />
  <rect x="30" y="70" width="3" height="6" fill="#a1887f" />
  <rect x="21" y="75" width="6" height="2" fill="#a1887f" />
  <rect x="29" y="75" width="6" height="2" fill="#a1887f" />

  <!-- Đầu đội mũ tai bèo -->
  <rect x="20" y="13" width="16" height="14" fill="#a1887f" rx="4" />
  <rect x="23" y="19" width="3" height="1.5" fill="#111" />
  <rect x="30" y="19" width="3" height="1.5" fill="#111" />
  
  <!-- Mũ tai bèo (Bucket hat xô) xanh rêu -->
  <path d="M 16 14 Q 28 8 40 14 L 38 10 Q 28 4 18 10 Z" fill="#558b2f" />
  <ellipse cx="28" cy="14" rx="14" ry="2" fill="#689f38" opacity="0.9" />
  <path d="M 22 14 C 22 8 34 8 34 14" fill="#33691e" />

  <!-- Tạp dề túi trước bụng -->
  <rect x="20" y="44" width="16" height="15" fill="#b0bec5" rx="1" />
  <rect x="20" y="43" width="16" height="2" fill="#78909c" />
  <path d="M 26 48 L 30 48 L 30 55 L 26 55 Z" fill="#90a4ae" />
</svg>'''
}

for name, svg in npcs.items():
    p = os.path.join(base_dir, name)
    if os.path.exists(p):
        with open(p, "w", encoding="utf-8") as f:
            f.write(svg)
        print(f"Updated {name}")
    else:
        print(f"Not found: {name}")
