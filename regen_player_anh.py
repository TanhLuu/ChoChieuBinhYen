import os

output_dir = "assets/art"
os.makedirs(output_dir, exist_ok=True)

# Dữ liệu SVG của Player (Anh) - áo phông, quần đùi
# Dùng cấu trúc các phần tay chân riêng biệt để dễ làm animation
# Đầu, thân, áo phông, quần đùi, tay, chân, điếu cày

svg_template = """<svg width="56" height="80" viewBox="0 0 256 256" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <radialGradient id="shadow" cx="50%" cy="50%" r="50%">
      <stop offset="0%" stop-color="#000000" stop-opacity="0.4"/>
      <stop offset="100%" stop-color="#000000" stop-opacity="0"/>
    </radialGradient>
  </defs>

  <!-- Bóng đổ -->
  <ellipse cx="128" cy="245" rx="50" ry="8" fill="url(#shadow)" />

  <!-- Chân sau -->
  {back_leg}

  <!-- Tay sau -->
  {back_arm}

  <!-- Thân trên & Áo phông -->
  <path d="M100,100 Q128,95 156,100 L160,165 Q128,175 96,165 Z" fill="#EAEAEA" stroke="#333" stroke-width="3"/>
  <!-- Cổ áo & Tay áo -->
  <path d="M110,105 Q128,115 146,105" fill="none" stroke="#e74c3c" stroke-width="4" stroke-linecap="round"/>
  <path d="M96,105 L80,135 L90,140 L102,115 Z" fill="#EAEAEA" stroke="#333" stroke-width="2"/>
  <path d="M160,105 L176,135 L166,140 L154,115 Z" fill="#EAEAEA" stroke="#333" stroke-width="2"/>
  
  <!-- Họa tiết áo phông -->
  <text x="128" y="140" font-family="Arial" font-size="20" font-weight="bold" fill="#e74c3c" text-anchor="middle">V N</text>

  <!-- Quần đùi -->
  <path d="M96,165 Q128,175 160,165 L165,200 L135,200 L128,185 L121,200 L91,200 Z" fill="#2980b9" stroke="#333" stroke-width="3"/>

  <!-- Đầu -->
  <!-- Cổ -->
  <path d="M120,80 L136,80 L134,105 L122,105 Z" fill="#f1c27d" />
  <!-- Khuôn mặt (nhìn nghiêng một chút) -->
  <ellipse cx="128" cy="65" rx="35" ry="40" fill="#f1c27d" stroke="#333" stroke-width="3"/>
  <path d="M135,55 Q145,55 155,60" fill="none" stroke="#333" stroke-width="2" stroke-linecap="round"/>
  <circle cx="145" cy="65" r="4" fill="#333"/>
  
  <!-- Tóc ngắn -->
  <path d="M95,65 Q100,30 128,25 Q160,25 160,50 L165,55 Q160,20 128,15 Q90,20 93,65 Z" fill="#222" />
  <path d="M120,20 L130,35 L145,22 L150,40" fill="none" stroke="#222" stroke-width="6" stroke-linecap="round"/>

  <!-- Điếu cày -->
  {dieu_cay}

  <!-- Chân trước -->
  {front_leg}

  <!-- Tay trước (cầm điếu cày) -->
  {front_arm}
</svg>"""

# Parts cho Idle state
idle_parts = {
    "back_leg": '<path d="M145,195 L145,235 L158,235" fill="none" stroke="#f1c27d" stroke-width="12" stroke-linecap="round" stroke-linejoin="round"/> <path d="M140,230 Q150,225 165,235 L140,245 Z" fill="#34495e"/>',
    "front_leg": '<path d="M110,195 L110,240 L125,240" fill="none" stroke="#f1c27d" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/> <path d="M105,235 Q115,230 132,240 L105,250 Z" fill="#34495e"/>',
    "back_arm": '<path d="M165,115 L180,150 L165,180" fill="none" stroke="#f1c27d" stroke-width="10" stroke-linecap="round" stroke-linejoin="round"/>',
    "front_arm": '<path d="M90,115 L70,145 L105,170" fill="none" stroke="#f1c27d" stroke-width="12" stroke-linecap="round" stroke-linejoin="round"/> <circle cx="110" cy="170" r="8" fill="#f1c27d"/>',
    "dieu_cay": '<g transform="translate(0, 0)"> <!-- Than dieu cay --><path d="M100,190 L165,55" stroke="#8B4513" stroke-width="16" stroke-linecap="round"/><path d="M100,190 L165,55" stroke="#A0522D" stroke-width="12" stroke-linecap="round"/><path d="M110,170 L125,140" stroke="#5C3A21" stroke-width="4"/><path d="M130,130 L145,100" stroke="#5C3A21" stroke-width="4"/><!-- Lo dieu --><ellipse cx="120" cy="155" rx="10" ry="15" fill="#5C3A21" transform="rotate(-65 120 155)"/><ellipse cx="123" cy="152" rx="4" ry="8" fill="#2A1708" transform="rotate(-65 123 152)"/><!-- Chan dieu --><path d="M100,185 L115,200" stroke="#5C3A21" stroke-width="10" stroke-linecap="round"/><path d="M105,195 L95,205" stroke="#5C3A21" stroke-width="10" stroke-linecap="round"/><!-- Khoi thuoc --><path d="M165,50 Q175,30 160,10" fill="none" stroke="#E0E0E0" stroke-width="4" stroke-linecap="round" stroke-dasharray="5,5" opacity="0.7"/><path d="M168,45 Q185,25 170,0" fill="none" stroke="#E0E0E0" stroke-width="3" stroke-linecap="round" stroke-dasharray="8,8" opacity="0.5"/></g>'
}

# Parts cho Walk 1
walk1_parts = {
    "back_leg": '<path d="M145,195 L160,220 L150,240" fill="none" stroke="#f1c27d" stroke-width="12" stroke-linecap="round" stroke-linejoin="round"/> <path d="M140,235 Q150,230 160,240 L140,245 Z" fill="#34495e"/>',
    "front_leg": '<path d="M110,195 L90,225 L105,245" fill="none" stroke="#f1c27d" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/> <path d="M98,240 Q110,235 120,245 L95,250 Z" fill="#34495e"/>',
    "back_arm": '<path d="M165,115 L185,140 L195,120" fill="none" stroke="#f1c27d" stroke-width="10" stroke-linecap="round" stroke-linejoin="round"/>',
    "front_arm": '<path d="M90,115 L70,140 L105,160" fill="none" stroke="#f1c27d" stroke-width="12" stroke-linecap="round" stroke-linejoin="round"/> <circle cx="110" cy="160" r="8" fill="#f1c27d"/>',
    "dieu_cay": '<g transform="translate(-5, 0) rotate(-5 128 128)">'+idle_parts['dieu_cay']+'</g>'
}

# Parts cho Walk 2
walk2_parts = {
    "back_leg": '<path d="M145,195 L120,225 L135,245" fill="none" stroke="#f1c27d" stroke-width="12" stroke-linecap="round" stroke-linejoin="round"/> <path d="M125,240 Q135,235 150,245 L125,250 Z" fill="#34495e"/>',
    "front_leg": '<path d="M110,195 L135,220 L125,240" fill="none" stroke="#f1c27d" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/> <path d="M115,235 Q125,230 135,240 L115,245 Z" fill="#34495e"/>',
    "back_arm": '<path d="M165,115 L160,150 L140,170" fill="none" stroke="#f1c27d" stroke-width="10" stroke-linecap="round" stroke-linejoin="round"/>',
    "front_arm": '<path d="M90,115 L60,150 L95,180" fill="none" stroke="#f1c27d" stroke-width="12" stroke-linecap="round" stroke-linejoin="round"/> <circle cx="100" cy="180" r="8" fill="#f1c27d"/>',
    "dieu_cay": '<g transform="translate(5, 5) rotate(5 128 128)">'+idle_parts['dieu_cay']+'</g>'
}

def generate_svg(filename, parts):
    svg_content = svg_template.format(**parts)
    filepath = os.path.join(output_dir, filename)
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(svg_content)
    print(f"Generated: {filepath}")

generate_svg("player_anh.svg", idle_parts)
generate_svg("player_anh_walk1.svg", walk1_parts)
generate_svg("player_anh_walk2.svg", walk2_parts)

print("Hoàn tất tạo hình ảnh Player 2D (phong cách thanh niên điếu cày quần đùi áo phông)")
