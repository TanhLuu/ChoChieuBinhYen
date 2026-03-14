import math

svg_content = """<svg xmlns="http://www.w3.org/2000/svg" width="160" height="95" viewBox="0 0 160 95" shape-rendering="geometricPrecision">
  <defs>
    <!-- Dynamic Red Gradients -->
    <linearGradient id="bodyRed" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0%" stop-color="#ff4b4b"/>
      <stop offset="40%" stop-color="#d32f2f"/>
      <stop offset="100%" stop-color="#9a0007"/>
    </linearGradient>
    <linearGradient id="highlight" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0%" stop-color="#ff7961" stop-opacity="0.8"/>
      <stop offset="100%" stop-color="#ffffff" stop-opacity="0"/>
    </linearGradient>
    <radialGradient id="wheelGrad" cx="50%" cy="50%" r="50%">
      <stop offset="0%" stop-color="#555"/>
      <stop offset="60%" stop-color="#1a1a1a"/>
      <stop offset="100%" stop-color="#0a0a0a"/>
    </radialGradient>
    <filter id="glow">
      <feGaussianBlur stdDeviation="1.5" result="coloredBlur"/>
      <feMerge>
        <feMergeNode in="coloredBlur"/>
        <feMergeNode in="SourceGraphic"/>
      </feMerge>
    </filter>
  </defs>

  <!-- Ground Shadow with pulse -->
  <ellipse cx="80" cy="85" rx="58" ry="5" fill="#111" opacity="0.4">
    <animate attributeName="rx" values="58;56;58" dur="0.8s" repeatCount="indefinite"/>
  </ellipse>

  <!-- Dynamic Motion Lines representing speed -->
  <g opacity="0.6">
    <line x1="10" y1="35" x2="40" y2="35" stroke="#ccc" stroke-width="2" stroke-linecap="round">
      <animate attributeName="x1" values="40; -10" dur="0.3s" repeatCount="indefinite"/>
      <animate attributeName="x2" values="70; 20" dur="0.3s" repeatCount="indefinite"/>
    </line>
    <line x1="5" y1="50" x2="25" y2="50" stroke="#aaa" stroke-width="1.5" stroke-linecap="round">
      <animate attributeName="x1" values="25; -15" dur="0.4s" repeatCount="indefinite"/>
      <animate attributeName="x2" values="45; 5" dur="0.4s" repeatCount="indefinite"/>
    </line>
    <!-- Wind streaks over the bike -->
    <path d="M 60 20 Q 90 15 130 20" stroke="#e0e0e0" stroke-width="1.5" fill="none" stroke-linecap="round" opacity="0.4">
       <animate attributeName="opacity" values="0;0.4;0" dur="0.6s" repeatCount="indefinite"/>
    </path>
  </g>

  <!-- Exhaust Smoke -->
  <g>
    <circle cx="20" cy="62" r="3" fill="#cfd4d8" opacity="0.8">
      <animateTransform attributeName="transform" type="translate" values="0,0; -18,-8" dur="0.7s" repeatCount="indefinite"/>
      <animate attributeName="r" values="3; 6" dur="0.7s" repeatCount="indefinite"/>
      <animate attributeName="opacity" values="0.8; 0" dur="0.7s" repeatCount="indefinite"/>
    </circle>
    <circle cx="20" cy="62" r="2" fill="#e0e5e9" opacity="0.9">
      <animateTransform attributeName="transform" type="translate" values="0,0; -12,-5" dur="0.5s" repeatCount="indefinite" begin="0.2s"/>
      <animate attributeName="r" values="2; 4" dur="0.5s" repeatCount="indefinite" begin="0.2s"/>
      <animate attributeName="opacity" values="0.9; 0" dur="0.5s" repeatCount="indefinite" begin="0.2s"/>
    </circle>
  </g>

  <!-- Bike Bobbing Animation -->
  <g>
    <animateTransform attributeName="transform" type="translate" values="0,0; 0,-1.5; 0,0" dur="0.4s" repeatCount="indefinite"/>

    <!-- Exhaust Pipe -->
    <path d="M 22 62 L 50 62 L 65 55" stroke="#666" stroke-width="5" fill="none" stroke-linejoin="round"/>
    <path d="M 22 62 L 50 62 L 65 55" stroke="#aaa" stroke-width="2" fill="none" stroke-linejoin="round" opacity="0.6"/>
    <ellipse cx="20" cy="62" rx="3" ry="5" fill="#333"/>
    
    <!-- Engine Core -->
    <path d="M 50 55 L 85 55 L 80 65 L 55 65 Z" fill="#2a2a2a"/>
    <circle cx="68" cy="60" r="9" fill="#111"/>
    <circle cx="68" cy="60" r="6" fill="#444"/>
    <line x1="55" y1="58" x2="80" y2="58" stroke="#555" stroke-width="1.5"/>
    <line x1="57" y1="62" x2="78" y2="62" stroke="#555" stroke-width="1.5"/>

    <!-- Frame (Sleek Angular Design) -->
    <!-- Rear body -->
    <path d="M 25 45 L 60 40 L 80 44 L 65 55 L 35 55 Z" fill="url(#bodyRed)"/>
    <!-- Gas Tank (Aggressive hump) -->
    <path d="M 60 40 L 75 25 Q 90 22 105 35 L 90 48 Z" fill="url(#bodyRed)"/>
    <path d="M 64 36 L 76 27 Q 88 25 98 33 L 88 43 Z" fill="url(#highlight)"/>
    
    <!-- Front Fairing / Beak (Sporty) -->
    <path d="M 105 35 Q 125 35 135 45 L 125 55 L 100 50 L 90 48 Z" fill="url(#bodyRed)"/>
    <path d="M 107 38 Q 120 38 128 45 L 118 50 L 100 47 Z" fill="url(#highlight)"/>

    <!-- Front Fork (Angled) -->
    <line x1="125" y1="70" x2="105" y2="20" stroke="#daa520" stroke-width="5" stroke-linecap="round"/>
    <line x1="124" y1="70" x2="104" y2="20" stroke="#ffd700" stroke-width="1.5" opacity="0.6" stroke-linecap="round"/>

    <!-- Seat (Stepped for rider) -->
    <path d="M 40 40 L 60 38 Q 65 35 70 30 L 75 25 L 65 25 L 55 35 L 35 38 Z" fill="#111"/>

    <!-- Headlight (Aggressive slit) -->
    <path d="M 130 40 L 138 43 L 130 46" fill="none" stroke="#fff" stroke-width="2" filter="url(#glow)"/>
    <path d="M 132 41 L 140 43 L 132 45" fill="none" stroke="#e0f7fa" stroke-width="1"/>
    
    <!-- Tail Light -->
    <ellipse cx="25" cy="45" rx="3" ry="5" fill="#ff1744"/>
    <ellipse cx="24" cy="45" rx="1.5" ry="3" fill="#ff8a80" filter="url(#glow)"/>

    <!-- Handlebars (Low clip-ons) -->
    <line x1="105" y1="20" x2="90" y2="22" stroke="#222" stroke-width="4" stroke-linecap="round"/>
    <circle cx="88" cy="22" r="3.5" fill="#111"/>

    <!-- Rider -->
    <g id="rider">
      <!-- Forward Leaning Torso -->
      <path d="M 60 30 Q 75 18 90 20 L 92 25 Q 75 25 65 35 Z" fill="#1e1e1e"/>
      <path d="M 65 28 Q 78 19 86 21 L 88 23 Z" fill="#3a3a3a"/>
      
      <!-- Back Leg (Knee tucked in) -->
      <path d="M 60 33 L 75 45 L 65 55" fill="none" stroke="#0a0a0a" stroke-width="8" stroke-linejoin="round"/>
      <circle cx="75" cy="45" r="4" fill="#222"/> <!-- Knee pad -->
      <rect x="62" y="52" width="10" height="5" rx="2" fill="#111" transform="rotate(-15 62 52)"/>
      
      <!-- Arm stretching forward -->
      <path d="M 85 20 L 95 25 L 88 22" fill="none" stroke="#2a2a2a" stroke-width="6" stroke-linejoin="round"/>
      
      <!-- Sleek Helmet -->
      <ellipse cx="80" cy="12" rx="11" ry="9" fill="#111" transform="rotate(15 80 12)"/>
      <!-- Visor -->
      <path d="M 80 5 Q 92 6 90 15 Q 85 10 75 12" fill="#2196f3" opacity="0.9" filter="url(#glow)"/>
      <path d="M 82 7 Q 88 8 90 12" fill="none" stroke="#fff" stroke-width="1.5" opacity="0.6"/>
      <!-- Small red accent on helmet -->
      <path d="M 72 6 Q 78 2 85 4" fill="none" stroke="#ff4b4b" stroke-width="2"/>
    </g>

  </g>

  <!-- Wheels (Outside the bobbing group so they stay planted and spin fast) -->
  <g>
    <!-- Rear Wheel -->
    <g>
      <circle cx="40" cy="70" r="17" fill="url(#wheelGrad)"/>
      <circle cx="40" cy="70" r="11" fill="#1a1a1a"/>
      <!-- Sporty 5-spoke rim -->
      <path d="M 40 70 L 40 59 M 40 70 L 50 66 M 40 70 L 47 78 M 40 70 L 33 78 M 40 70 L 30 66" stroke="#c0c0c0" stroke-width="2.5"/>
      <circle cx="40" cy="70" r="13" fill="none" stroke="#888" stroke-width="1"/>
      <!-- Spin animation -->
      <animateTransform attributeName="transform" type="rotate" from="0 40 70" to="360 40 70" dur="0.25s" repeatCount="indefinite"/>
    </g>
    <circle cx="40" cy="70" r="3" fill="#aaa"/> <!-- Axel -->
  </g>

  <g>
    <!-- Front Wheel -->
    <g>
      <circle cx="120" cy="70" r="17" fill="url(#wheelGrad)"/>
      <circle cx="120" cy="70" r="11" fill="#1a1a1a"/>
      <!-- Brake Disc -->
      <circle cx="120" cy="70" r="8" fill="none" stroke="#a0a0a0" stroke-width="2" stroke-dasharray="2 1"/>
      <!-- Sporty 5-spoke rim -->
      <path d="M 120 70 L 120 59 M 120 70 L 130 66 M 120 70 L 127 78 M 120 70 L 113 78 M 120 70 L 110 66" stroke="#c0c0c0" stroke-width="2.5"/>
      <circle cx="120" cy="70" r="13" fill="none" stroke="#888" stroke-width="1"/>
      <!-- Spin animation -->
      <animateTransform attributeName="transform" type="rotate" from="0 120 70" to="360 120 70" dur="0.25s" repeatCount="indefinite"/>
    </g>
    <circle cx="120" cy="70" r="3" fill="#aaa"/> <!-- Axel -->
  </g>

</svg>"""

with open('f:\\FPT\\KY_7\\PRU\\GameGodot\\PheJourney\\assets\\art\\hub\\motorbike_red.svg', 'w', encoding='utf-8') as f:
    f.write(svg_content)

print("Created animated motorbike_red.svg")
