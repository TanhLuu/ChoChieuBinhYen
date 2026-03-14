import os

SVG = """<svg xmlns="http://www.w3.org/2000/svg" width="160" height="130" viewBox="0 0 160 130" shape-rendering="geometricPrecision">
  <defs>
    <!-- Gradients -->
    <linearGradient id="bodyRed" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0%" stop-color="#ff4b4b"/>
      <stop offset="60%" stop-color="#cc0000"/>
      <stop offset="100%" stop-color="#800000"/>
    </linearGradient>
    <linearGradient id="seatGlow" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0%" stop-color="#4a3b32"/>
      <stop offset="100%" stop-color="#2a201a"/>
    </linearGradient>
    <linearGradient id="visor" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0%" stop-color="#3498db"/>
      <stop offset="100%" stop-color="#2980b9"/>
    </linearGradient>
  </defs>

  <!-- Bóng đổ dưới gầm xe -->
  <ellipse cx="80" cy="100" rx="65" ry="6" fill="#000" opacity="0.35"/>

  <!-- KHUNG XE MÁY (phần thân) -->
  
  <!-- Chắn bùn sau & Thân cốp -->
  <!-- Khúc đuôi xe quanh x=30 đến 65 -->
  <path d="M 28,60 C 25,75 30,85 45,85 L 65,85 C 75,85 80,75 80,60 Z" fill="url(#bodyRed)" stroke="#400000" stroke-width="2"/>
  
  <!-- Baga / Giá đèo hàng sau -->
  <path d="M 18,52 L 35,52 L 35,60 L 18,60 Z" fill="#b0bcc2" stroke="#546e7a" stroke-width="1.5" rx="2" ry="2"/>
  <path d="M 22,48 L 22,54" stroke="#546e7a" stroke-width="2"/>

  <!-- Yên xe bọc da -->
  <!-- Yên chính tịnh x=35 -> 70 -->
  <path d="M 33,52 C 40,48 65,48 72,52 L 72,58 C 65,60 40,60 33,58 Z" fill="url(#seatGlow)" stroke="#1a120e" stroke-width="1.5"/>

  <!-- Ống xả (pô xe) -->
  <path d="M 68,85 C 50,90 20,88 8,86 C 6,85 6,83 8,82 C 20,84 50,86 68,81 Z" fill="#cfd8dc" stroke="#546e7a" stroke-width="1.5"/>
  <circle cx="8" cy="84" r="2.5" fill="#263238"/>

  <!-- Máy xe & Cục lốc -->
  <circle cx="75" cy="82" r="10" fill="#90a4ae" stroke="#546e7a" stroke-width="1"/>
  <circle cx="75" cy="82" r="6" fill="#607d8b"/>

  <!-- Khung Sườn dưới chân (Đế để chân y=82, x=80->100) -->
  <path d="M 75,84 L 105,84 L 115,70 L 105,62 L 78,80" fill="#e0e0e0" stroke="#90a4ae" stroke-width="2" stroke-linejoin="round"/>
  <!-- Để chân cao su -->
  <rect x="85" y="81" width="18" height="4" rx="2" fill="#263238"/>

  <!-- Phần Yếm trước (Cowl) & Cổ xe -->
  <path d="M 103,45 C 115,40 120,45 125,50 C 130,65 120,80 115,80 C 105,80 100,65 105,55 Z" fill="url(#bodyRed)" stroke="#400000" stroke-width="1.5"/>
  <path d="M 115,45 L 125,82" stroke="#546e7a" stroke-width="4" stroke-linecap="round"/>

  <!-- Giảm xóc sau (Phuộc) -->
  <!-- Nối đuôi xe với tâm bánh sau x=37, y=84 -->
  <line x1="45" y1="60" x2="37" y2="84" stroke="#cfd8dc" stroke-width="4" stroke-linecap="round"/>
  <!-- Lò xo -->
  <line x1="42" y1="65" x2="39" y2="78" stroke="#f1c40f" stroke-width="5" stroke-dasharray="2,2"/>
  
  <!-- Giảm xóc trước -->
  <!-- Nối yếm trước với bánh trước x=123, y=84 -->
  <line x1="123" y1="65" x2="123" y2="84" stroke="#cfd8dc" stroke-width="4" stroke-linecap="round"/>

  <!-- Đèn pha & Tay lái -->
  <circle cx="120" cy="38" r="8" fill="#ecf0f1" stroke="#b0bcc2" stroke-width="2"/>
  <!-- Gương chiếu hậu -->
  <line x1="110" y1="36" x2="105" y2="25" stroke="#90a4ae" stroke-width="2"/>
  <ellipse cx="102" cy="22" rx="4" ry="6" fill="#111"/>

  <!--===========================================-->
  <!-- NGƯỜI LÁI XE (RIDER) -->
  <!--===========================================-->
  
  <!-- Chân trái (Khuất sau xe/động cơ) -->
  <path d="M 68,60 C 72,70 80,78 90,80 L 95,83 L 95,86 C 90,86 85,84 85,84 C 75,78 63,65 65,58 Z" fill="#2c3e50" stroke="#1a252f" stroke-width="1.5"/>
  
  <!-- Thân người -->
  <!-- Áo xám -->
  <path d="M 55,55 C 45,55 45,35 55,25 L 85,25 C 90,30 95,45 80,55 Z" fill="#95a5a6" stroke="#2c3e50" stroke-width="2"/>
  <path d="M 55,25 L 75,25 L 70,55 L 55,55 Z" fill="#7f8c8d" opacity="0.5"/>

  <!-- Cổ & Khuôn mặt -->
  <path d="M 75,20 C 75,25 80,27 85,25 L 85,15 L 75,15 Z" fill="#f1c27d"/>

  <!-- Mũ bảo hiểm (Màu vàng đất xịn xò) -->
  <!-- Vỏ mũ -->
  <path d="M 65,18 C 65,-2 95,-2 92,18 C 92,20 65,20 65,18 Z" fill="#f39c12" stroke="#d35400" stroke-width="2"/>
  <!-- Kính mũ bảo hiểm -->
  <path d="M 75,10 C 75,5 92,5 91,15 L 80,18 C 75,17 75,10 75,10 Z" fill="url(#visor)" opacity="0.9" stroke="#fff" stroke-width="0.5"/>
  <path d="M 77,8 L 86,8" stroke="#fff" stroke-width="2" stroke-linecap="round" opacity="0.6"/>

  <!-- Khăn quàng bay phía sau -->
  <path d="M 70,25 C 50,30 30,22 25,28 C 45,35 60,35 70,28 Z" fill="#e74c3c"/>

  <!-- Tay lái (Cầm vô-lăng y=38) -->
  <!-- Tay bám bắp đùi -> Tay chồm qua cổ xe -->
  <path d="M 75,28 C 85,28 100,32 112,38" fill="none" stroke="#bdc3c7" stroke-width="7" stroke-linecap="round"/>
  <circle cx="112" cy="38" r="4" fill="#f1c27d"/> <!-- Bàn tay -->
  <path d="M 75,28 C 85,28 100,32 112,38" fill="none" stroke="#2c3e50" stroke-width="1.5" stroke-dasharray="10,2" stroke-linecap="round"/>

  <!-- Chân phải (Che phía ngoài bề mặt thân xe) -->
  <!-- Đùi -->
  <path d="M 68,52 C 70,68 85,73 90,75 C 92,80 92,84 94,84 L 92,86 C 85,86 70,75 62,60 C 60,55 64,52 68,52 Z" fill="#34495e" stroke="#1a252f" stroke-width="2"/>
  <!-- Bàn chân đi giày -->
  <path d="M 94,82 L 105,82 C 108,82 108,86 105,86 L 92,86 Z" fill="#e67e22" stroke="#d35400" stroke-width="1.5"/>

</svg>"""

def main():
    path = os.path.join(os.path.dirname(__file__), "..", "assets", "art", "hub", "motorbike_red.svg")
    with open(path, "w", encoding="utf-8") as f:
        f.write(SVG)
    print(f"Fixed {path} successfully!")

if __name__ == "__main__":
    main()
