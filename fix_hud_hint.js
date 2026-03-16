const fs = require('fs');
let b = fs.readFileSync('scripts/main/deskverse_main.gd', 'utf8');

b = b.replace(/_set_hint_text\("🅴 mở tương tác.*?bột.*?"\)/g, 
  '_set_hint_text("🅴 Mở tương tác/Map   ⌨️ TAB 🎒   [Z] ⚡ Cậu Vàng   Giữ [Q,E,R,F] + Lăn: Chọn đồ")');

b = b.replace(/_set_hint_text\("🆁 ↩️.*?bột.*?"\)/g, 
  '_set_hint_text("🆁 Thoát   ⌨️ TAB 🎒   [Z] ⚡ Cậu Vàng   Giữ [Q,E,R,F] + Lăn: Chọn đồ")');

fs.writeFileSync('scripts/main/deskverse_main.gd', b, 'utf8');
console.log('Fixed deskverse_main.gd');
