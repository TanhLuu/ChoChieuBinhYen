# -*- coding: utf-8 -*-
import os

base_dir = r"assets\art\hub"

npcs = {
    "npc_customer.svg": """<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80">
  <defs>
    <!-- Tông da vàng Á Ðông -->
    <linearGradient id="vn_skin" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#FFE4C4"/><stop offset="100%" stop-color="#E3B593"/></linearGradient>
  </defs>
  <ellipse cx="28" cy="76" rx="14" ry="4" fill="rgba(0,0,0,0.3)"/>
  
  <!-- Chân -->
  <path d="M 23 48 L 22 73 L 26 73 L 27 48 Z" fill="url(#vn_skin)"/>
  <path d="M 33 48 L 34 73 L 30 73 L 29 48 Z" fill="url(#vn_skin)"/>
  
  <!-- Dép t? ong vàng d?c trung -->
  <ellipse cx="24" cy="74" rx="4" ry="2" fill="#FFC107"/>
  <path d="M 22 73 Q 24 70 26 73" fill="none" stroke="#FFA000" stroke-width="1.5"/>
  <ellipse cx="32" cy="74" rx="4" ry="2" fill="#FFC107"/>
  <path d="M 30 73 Q 32 70 34 73" fill="none" stroke="#FFA000" stroke-width="1.5"/>
  
  <!-- Qu?n dùi (Hoa van r?n ri/don gi?n) -->
  <path d="M 18 36 L 38 36 L 36 52 L 28 46 L 20 52 Z" fill="#607D8B"/>
  <circle cx="22" cy="44" r="2" fill="#455A64"/>
  <circle cx="34" cy="42" r="2" fill="#455A64"/>
  <circle cx="26" cy="48" r="1.5" fill="#455A64"/>
  
  <!-- Áo ba l? tr?ng -->
  <path d="M 20 20 C 28 18 36 20 36 20 C 38 28 36 38 34 40 L 22 40 C 20 38 18 28 20 20 Z" fill="#F5F5F5"/>
  <path d="M 21 20 Q 28 28 35 20" fill="none" stroke="#E0E0E0" stroke-width="1"/>
  
  <!-- Tay C?m -->
  <path d="M 18 20 L 14 36 L 18 40 L 20 30" fill="url(#vn_skin)"/>
  <path d="M 38 20 L 42 36 L 38 40 L 36 30" fill="url(#vn_skin)"/>
  
  <!-- C? & Ð?u -->
  <rect x="25" y="16" width="6" height="6" fill="url(#vn_skin)"/>
  <path d="M 22 6 C 34 6 36 12 34 18 C 30 22 26 22 22 18 C 18 12 20 6 22 6 Z" fill="url(#vn_skin)"/>
  
  <!-- Tóc tai g?n gàng ki?u VN -->
  <path d="M 20 10 C 18 4 28 2 36 6 C 38 8 37 12 35 10 C 32 6 24 6 20 10 Z" fill="#111111"/>
  <path d="M 21 4 C 28 2 34 3 37 6 Q 30 4 21 4 Z" fill="#212121"/>
  
  <!-- Khuôn m?t Á Ðông -->
  <ellipse cx="25" cy="12" rx="1.2" ry="1" fill="#111111"/>
  <ellipse cx="31" cy="12" rx="1.2" ry="1" fill="#111111"/>
  <path d="M 23 10 Q 25 9 27 10" fill="none" stroke="#111" stroke-width="1"/>
  <path d="M 29 10 Q 31 9 33 10" fill="none" stroke="#111" stroke-width="1"/>
  <path d="M 27 14 L 29 15 L 27 16 Z" fill="#CCA587"/>
</svg>""",

    "npc_female_citizen.svg": """<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80">
  <defs>
    <linearGradient id="vn_skin2" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#FFE0CC"/><stop offset="100%" stop-color="#E6B098"/></linearGradient>
    <!-- Màu Ð? B? Hoa d?c trung VN -->
    <linearGradient id="dobo" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#F48FB1"/><stop offset="100%" stop-color="#AD1457"/></linearGradient>
  </defs>
  <ellipse cx="28" cy="76" rx="12" ry="3" fill="rgba(0,0,0,0.3)"/>
  
  <!-- Qu?n d? b? -->
  <path d="M 21 40 L 19 70 L 26 70 L 28 46 L 30 70 L 37 70 L 35 40 Z" fill="url(#dobo)"/>
  <!-- H?a ti?t bông hoa trên d? b? -->
  <circle cx="23" cy="46" r="1.5" fill="#FFF"/>
  <circle cx="33" cy="54" r="1.5" fill="#FFF"/>
  <circle cx="24" cy="62" r="1.5" fill="#FFF"/>
  <circle cx="32" cy="66" r="1.5" fill="#FFF"/>
  
  <!-- Ð? dép mút x?p -->
  <rect x="18" y="70" width="8" height="4" rx="2" fill="#D81B60"/>
  <rect x="30" y="70" width="8" height="4" rx="2" fill="#D81B60"/>
  
  <!-- Áo d? b? -->
  <path d="M 20 22 C 28 20 36 22 38 28 C 39 36 36 42 28 42 C 20 42 17 36 18 28 Z" fill="url(#dobo)"/>
  <circle cx="28" cy="26" r="1.5" fill="#FFF"/>
  <circle cx="22" cy="34" r="1.5" fill="#FFF"/>
  <circle cx="34" cy="30" r="1.5" fill="#FFF"/>
  
  <!-- Tay -->
  <path d="M 18 26 L 14 38 L 16 42 L 20 32 Z" fill="url(#vn_skin2)"/>
  <path d="M 38 26 L 42 38 L 40 42 L 36 32 Z" fill="url(#vn_skin2)"/>
  <path d="M 16 38 C 22 46 34 46 40 38 Z" fill="none" stroke="#D81B60" stroke-width="2"/> <!-- túi xách ho?c vi?n áo ch? V -->
  
  <!-- Ð?u -->
  <rect x="25" y="18" width="6" height="6" fill="url(#vn_skin2)"/>
  <path d="M 22 8 C 34 8 36 14 34 20 C 30 24 26 24 22 20 C 18 14 20 8 22 8 Z" fill="url(#vn_skin2)"/>
  
  <!-- Tóc búi k?p càng cua (Claw clip bun) -->
  <path d="M 28 4 C 18 4 18 14 20 18 C 22 14 26 4 28 4 C 30 4 34 14 36 18 C 38 14 38 4 28 4 Z" fill="#1A1A1A"/>
  <ellipse cx="28" cy="4" rx="6" ry="4" fill="#0A0A0A"/>
  <!-- K?p càng cua (d?) -->
  <rect x="25" y="2" width="6" height="4" rx="1" fill="#E53935"/>
  <path d="M 26 2 L 26 0 M 28 2 L 28 0 M 30 2 L 30 0" stroke="#FFCDD2" stroke-width="0.8"/>
  
  <!-- M?t -->
  <path d="M 24 13 Q 25 12 26 13 Q 25 14 24 13 Z" fill="#1A1A1A"/>
  <path d="M 30 13 Q 31 12 32 13 Q 31 14 30 13 Z" fill="#1A1A1A"/>
  <path d="M 27 17 Q 28 18 29 17" fill="none" stroke="#E57373" stroke-width="1.2"/>
</svg>""",

    "npc_female_tea.svg": """<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80">
  <defs>
    <linearGradient id="vn_skin_tea" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#FFE4C4"/><stop offset="100%" stop-color="#DCA580"/></linearGradient>
  </defs>
  <ellipse cx="28" cy="76" rx="14" ry="4" fill="rgba(0,0,0,0.3)"/>
  
  <!-- Qu?n âu dài den -->
  <path d="M 20 40 L 18 72 L 26 72 L 28 46 L 30 72 L 38 72 L 36 40 Z" fill="#212121"/>
  <!-- Dép/Giày b?t -->
  <path d="M 18 71 H 26 V 74 H 18 Z" fill="#424242"/>
  <path d="M 30 71 H 38 V 74 H 30 Z" fill="#424242"/>
  
  <!-- Áo ch?ng n?ng/Áo khoác so mi tay dài (Sun coat/Loose shirt) -->
  <path d="M 16 22 C 28 18 36 22 40 28 C 42 40 38 46 28 46 C 18 46 14 40 16 22 Z" fill="#81D4FA"/>
  <path d="M 28 22 L 28 46" stroke="#4FC3F7" stroke-width="1.5"/> <!-- Hàng cúc -->
  
  <!-- Túi deo chéo d?ng ti?n l? (Fanny pack) -->
  <path d="M 18 24 L 34 42" stroke="#424242" stroke-width="2"/>
  <rect x="25" y="38" width="12" height="6" rx="2" fill="#5D4037"/>
  
  <!-- Tay c?m mâm/khay trà -->
  <path d="M 16 22 C 14 30 12 38 18 40 L 22 36" fill="#81D4FA"/>
  <path d="M 40 22 C 42 30 44 38 38 40 L 34 36" fill="#81D4FA"/>
  <path d="M 16 38 C 22 42 34 42 40 38" fill="none" stroke="#D7CCC8" stroke-width="3"/> <!-- Khay nh?a -->
  <rect x="22" y="32" width="5" height="6" rx="1" fill="#FFECB3"/> <!-- C?c nhân tr?n/trà dá -->
  <rect x="29" y="33" width="4" height="5" rx="1" fill="#FFECB3"/>
  <path d="M 24 38 L 24 35 M 31 38 L 31 36" stroke="#4E342E" stroke-width="1"/> <!-- Nu?c voi -->
  
  <!-- Ð?u & Mu bucket (Mu s?p ki?u bán hàng) -->
  <path d="M 24 10 C 32 10 34 16 32 20 C 30 24 26 24 24 20 C 22 16 22 10 24 10 Z" fill="url(#vn_skin_tea)"/>
  
  <!-- Mu v?i vành cup (Bà hay d?i) -->
  <path d="M 16 14 C 20 6 36 6 40 14 C 44 18 36 16 28 16 C 20 16 12 18 16 14 Z" fill="#BCAAA4"/>
  <path d="M 20 10 C 24 4 32 4 36 10 Z" fill="#8D6E63"/>
  
  <!-- Kh?u trang kéo xu?ng c?m -->
  <path d="M 23 18 Q 28 22 33 18 Q 28 24 23 18 Z" fill="#B2DFDB"/>
  
  <!-- Khuôn m?t Á Ðông -->
  <ellipse cx="26" cy="14" rx="1" ry="1" fill="#1A1A1A"/>
  <ellipse cx="30" cy="14" rx="1" ry="1" fill="#1A1A1A"/>
  <path d="M 25 12 Q 26 11 27 12" fill="none" stroke="#1A1A1A" stroke-width="1"/>
  <path d="M 29 12 Q 30 11 31 12" fill="none" stroke="#1A1A1A" stroke-width="1"/>
</svg>""",

    "npc_female_vendor.svg": """<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80">
  <defs>
    <linearGradient id="vn_skin3" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#E2B79A"/><stop offset="100%" stop-color="#C58D6D"/></linearGradient>
  </defs>
  <ellipse cx="28" cy="76" rx="14" ry="4" fill="rgba(0,0,0,0.3)"/>
  
  <!-- Qu?n ?ng l?a den ru -->
  <path d="M 22 40 C 20 60 18 72 26 72 C 28 72 28 55 28 40 Z" fill="#1A1A1A"/>
  <path d="M 34 40 C 36 60 38 72 30 72 C 28 72 28 55 28 40 Z" fill="#1A1A1A"/>
  
  <!-- Chân tr?n (di chân d?t ho?c dép m?ng) -->
  <path d="M 21 72 C 21 75 27 75 27 72 Z" fill="url(#vn_skin3)"/>
  <path d="M 35 72 C 35 75 29 75 29 72 Z" fill="url(#vn_skin3)"/>
  
  <!-- Áo bà ba nâu m?c -->
  <path d="M 18 24 C 26 20 30 20 38 24 C 40 32 36 42 28 42 C 20 42 16 32 18 24 Z" fill="#795548"/>
  <!-- V?t áo bà ba r? tà 2 bên -->
  <path d="M 28 24 V 42" stroke="#5D4037" stroke-width="1.5"/>
  <circle cx="28" cy="28" r="1" fill="#4E342E"/>
  <circle cx="28" cy="34" r="1" fill="#4E342E"/>
  <circle cx="28" cy="39" r="1" fill="#4E342E"/>
  
  <!-- Tay áo x?n / c?m thúng mít/rau -->
  <path d="M 18 24 L 14 34 L 16 36 L 20 30 Z" fill="#795548"/>
  <path d="M 38 24 L 42 34 L 40 36 L 36 30 Z" fill="#795548"/>
  <path d="M 14 34 C 18 44 26 48 26 44 L 20 38 Z" fill="url(#vn_skin3)"/>
  <path d="M 42 34 C 38 44 30 48 30 44 L 36 38 Z" fill="url(#vn_skin3)"/>
  
  <!-- Thúng rá tre dan (Bamboo basket) -->
  <path d="M 10 42 C 20 54 36 54 46 42 Z" fill="#A1887F"/>
  <path d="M 12 44 L 44 44 M 16 48 L 40 48 M 22 51 L 34 51" stroke="#6D4C41" stroke-width="1"/>
  <!-- Vài m? rau c? qu? trong thúng -->
  <circle cx="22" cy="42" r="3" fill="#4CAF50"/>
  <ellipse cx="28" cy="40" rx="4" ry="2" fill="#8BC34A"/>
  <circle cx="34" cy="42" r="3" fill="#D32F2F"/>
  <circle cx="30" cy="44" r="2.5" fill="#FFC107"/>
  
  <!-- C? & Khuôn m?t -->
  <path d="M 24 10 C 30 10 32 16 32 20 C 30 22 26 22 24 20 C 22 16 22 10 24 10 Z" fill="url(#vn_skin3)"/>
  
  <!-- Nón Lá Vi?t Nam (Conical Hat) chóp nh?n chu?n -->
  <path d="M 28 2 L 8 14 C 18 16 38 16 48 14 Z" fill="#FFE082"/>
  <!-- Nan nón -->
  <path d="M 28 2 L 14 14.5 M 28 2 L 20 15.5 M 28 2 L 28 16 M 28 2 L 36 15.5 M 28 2 L 42 14.5" stroke="#D4A373" stroke-width="0.8"/>
  <!-- D?i quai nón v?i m?m -->
  <path d="M 18 14 Q 28 26 38 14" fill="none" stroke="#EC407A" stroke-width="1.2"/>
  
  <!-- M?t (ch? hi?n n?a du?i) -->
  <path d="M 25 15 L 26 16 L 25 17 Z" fill="#9E5D42"/>
  <path d="M 31 15 L 30 16 L 31 17 Z" fill="#9E5D42"/>
  <path d="M 27 18 Q 28 19 29 18" fill="none" stroke="#1A1A1A" stroke-width="0.8"/>
</svg>""",

    "npc_oldman.svg": """<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80">
  <defs>
    <linearGradient id="vn_old_skin" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#E1B898"/><stop offset="100%" stop-color="#C29471"/></linearGradient>
  </defs>
  <ellipse cx="28" cy="76" rx="14" ry="4" fill="rgba(0,0,0,0.3)"/>
  
  <!-- G?y g? m?c d?ng th?ng -->
  <path d="M 44 26 L 41 76 L 39 76 L 42 26 Z" fill="#5D4037"/>
  <circle cx="43" cy="25" r="2" fill="#3E2723"/>
  
  <!-- Qu?n tây cu xám/kaki g?p ?ng -->
  <path d="M 22 42 C 20 54 20 62 26 62 L 28 62 C 28 54 26 48 26 42 Z" fill="#757575"/>
  <path d="M 34 42 C 36 54 36 62 30 62 L 28 62 C 28 54 30 48 30 42 Z" fill="#757575"/>
  <rect x="21" y="60" width="6" height="3" fill="#616161"/> <!-- G?u qu?n -->
  <rect x="29" y="60" width="6" height="3" fill="#616161"/>
  
  <!-- Ðôi châm xuong x?u -->
  <path d="M 23 63 C 23 70 26 74 26 72 Z" fill="url(#vn_old_skin)"/>
  <path d="M 33 63 C 33 70 30 74 30 72 Z" fill="url(#vn_old_skin)"/>
  <rect x="22" y="72" width="5" height="2" fill="#424242"/> <!-- Dép cao su mòn -->
  <rect x="29" y="72" width="5" height="2" fill="#424242"/>
  
  <!-- Áo lót d?t kim màu cháo lòng (ba l? c? già) -->
  <path d="M 18 24 C 26 20 30 20 38 24 C 40 32 36 44 28 44 C 20 44 16 32 18 24 Z" fill="#F0F4C3"/>
  <!-- C? khoét sâu -->
  <path d="M 22 24 C 28 30 34 24 34 24 Z" fill="url(#vn_old_skin)"/>
  
  <!-- Vai & Tay c? -->
  <path d="M 18 24 L 14 38 L 18 42 L 20 30 Z" fill="url(#vn_old_skin)"/> <!-- tay sau lung -->
  <path d="M 38 24 L 42 34 L 45 28 L 42 28 C 40 30 38 34 38 34 Z" fill="url(#vn_old_skin)"/> <!-- tay c?m g?y -->
  
  <!-- Ð?u & C? -->
  <path d="M 22 8 C 32 8 34 16 32 20 C 30 24 26 24 22 20 C 18 16 18 8 22 8 Z" fill="url(#vn_old_skin)"/>
  
  <!-- N?p nhan & M?t d?c trung ngu?i châu Á có tu?i -->
  <path d="M 22 10 H 32 M 23 12 H 31" stroke="#A97E5D" stroke-width="0.8"/> <!-- Nhan trán -->
  <path d="M 23 15 Q 25 14 27 15" fill="none" stroke="#4E342E" stroke-width="1"/>
  <path d="M 29 15 Q 31 14 33 15" fill="none" stroke="#4E342E" stroke-width="1"/>
  <circle cx="25" cy="15" r="0.8" fill="#1A1A1A"/>
  <circle cx="31" cy="15" r="0.8" fill="#1A1A1A"/>
  <path d="M 26 19 L 28 20 L 27 21 Z" fill="#BCAAA4"/>
  
  <!-- Râu dê nhàn nh?t (Râu trê m?ng c?a các c? VN) -->
  <path d="M 28 23 C 27 28 29 32 29 32" fill="none" stroke="#EEEEEE" stroke-width="1.2"/>
  <path d="M 27 23 C 25 26 26 29 26 29" fill="none" stroke="#EEEEEE" stroke-width="1"/>
  
  <!-- Tóc lua thua b?c -->
  <path d="M 20 12 C 16 8 20 4 24 5 C 20 7 18 10 20 12 Z" fill="#E0E0E0"/>
  <path d="M 36 12 C 40 8 36 4 32 5 C 36 7 38 10 36 12 Z" fill="#E0E0E0"/>
</svg>""",

    "npc_vendor.svg": """<svg xmlns="http://www.w3.org/2000/svg" width="56" height="80" viewBox="0 0 56 80">
  <defs>
    <linearGradient id="vn_vendor_skin" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#E2BA9D"/><stop offset="100%" stop-color="#C28760"/></linearGradient>
    <linearGradient id="apron" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stop-color="#2E7D32"/><stop offset="100%" stop-color="#1B5E20"/></linearGradient>
  </defs>
  <ellipse cx="28" cy="76" rx="14" ry="4" fill="rgba(0,0,0,0.3)"/>
  
  <!-- Qu?n r?n ri / kaki do -->
  <path d="M 22 46 C 20 60 20 70 26 70 L 28 70 C 28 60 26 50 26 46 Z" fill="#4B5320"/>
  <path d="M 34 46 C 36 60 36 70 30 70 L 28 70 C 28 60 30 50 30 46 Z" fill="#4B5320"/>
  
  <!-- ?ng cao su di ch? (Rubber Boots) d?c trung -->
  <path d="M 20 62 C 20 74 26 76 28 72 L 26 62 Z" fill="#37474F"/>
  <path d="M 36 62 C 36 74 30 76 28 72 L 30 62 Z" fill="#37474F"/>
  <ellipse cx="24" cy="62" rx="4" ry="1.5" fill="#263238"/>
  <ellipse cx="32" cy="62" rx="4" ry="1.5" fill="#263238"/>
  
  <!-- Áo thun c?c tay xanh Lam -->
  <path d="M 16 26 C 26 22 30 22 40 26 C 42 34 38 42 34 44 L 22 44 C 18 42 14 34 16 26 Z" fill="#1565C0"/>
  
  <!-- Tay san ch?c Á Ðông -->
  <path d="M 16 26 C 14 34 12 40 14 42 L 18 36 Z" fill="url(#vn_vendor_skin)"/>
  <path d="M 40 26 C 42 34 44 40 42 42 L 38 36 Z" fill="url(#vn_vendor_skin)"/>
  <!-- Tay áo ng?n -->
  <path d="M 16 26 L 14 32 L 18 30 Z" fill="#0D47A1"/>
  <path d="M 40 26 L 42 32 L 38 30 Z" fill="#0D47A1"/>
  
  <!-- T?p d? nh?a bóng d?c trung ? ch? (Dark green plastic apron) -->
  <path d="M 22 36 C 28 38 34 36 34 36 C 36 46 36 56 32 60 L 24 60 C 20 56 20 46 22 36 Z" fill="url(#apron)"/>
  <path d="M 22 36 L 22 28 L 24 28 L 24 36 Z" fill="#1B5E20"/> <!-- Quai y?m -->
  <path d="M 34 36 L 34 28 L 32 28 L 32 36 Z" fill="#1B5E20"/>
  <!-- Ph?n quang nh? gi? m? nh?a bóng -->
  <path d="M 24 40 C 26 42 27 48 26 54 L 25 54 C 26 48 25 42 24 40 Z" fill="#A5D6A7" opacity="0.5"/>
  
  <!-- Ð?u & C? -->
  <path d="M 22 10 C 34 10 36 16 34 22 C 32 26 24 26 22 22 C 18 16 20 10 22 10 Z" fill="url(#vn_vendor_skin)"/>
  
  <!-- Tóc dinh/d?u cua den -->
  <path d="M 22 10 C 28 8 34 10 35 14 C 32 11 26 11 21 14 C 20 12 21 10 22 10 Z" fill="#111111"/>
  
  <!-- M?t Á Ðông, c?p râu quai nón m? (s?ch s? hon) -->
  <ellipse cx="25" cy="16" rx="1.2" ry="1" fill="#1A1A1A"/>
  <ellipse cx="31" cy="16" rx="1.2" ry="1" fill="#1A1A1A"/>
  <path d="M 23 14 Q 25 13 27 14" fill="none" stroke="#1A1A1A" stroke-width="1.2"/>
  <path d="M 29 14 Q 31 13 33 14" fill="none" stroke="#1A1A1A" stroke-width="1.2"/>
  <path d="M 26 23 Q 28 22 30 23" fill="none" stroke="#8D6E63" stroke-width="1.2"/> <!-- Mi?ng -->
</svg>"""
}

# Ð?m b?o thu m?c t?n t?i
os.makedirs(base_dir, exist_ok=True)

for filename, content in npcs.items():
    path = os.path.join(base_dir, filename)
    with open(path, "w", encoding="utf-8") as f:
        f.write(content.strip())
    print(f"Generated {filename}")

print("T?o l?i thành công NPC Vi?t Nam!")

