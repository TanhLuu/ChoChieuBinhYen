const fs = require('fs');

let start = fs.readFileSync('scripts/main/start_menu.gd', 'utf8');

start = start.replace(/const GUIDE_TEXT := "\[b\]Điều khiển cơ bản\[\/b\]\\n• Di chuyển: \[color=#ffe08a\]W \/ A \/ S \/ D\[\/color\]\\n• Chém cận chiến: \[color=#ffe08a\]Chuột trái\[\/color\]\\n• Phóng lợn tầm xa: \[color=#ffe08a\]Chuột phải\[\/color\]\\n• Dùng điếu cày: \[color=#ffe08a\]F\[\/color\]\\n• Né hoặc lăn: \[color=#ffe08a\]Space\[\/color\]\\n• Tương tác và chọn map: \[color=#ffe08a\]E\[\/color\]\\n• Rút khỏi Địa bàn băng đảng: \[color=#ffe08a\]R\[\/color\]\\n• Mở ba lô: \[color=#ffe08a\]Tab\[\/color\]\\n• Tổng tấn công của Cậu Vàng: \[color=#ffe08a\]Z\[\/color\]/g, 
`const GUIDE_TEXT := "[b]Điều khiển cơ bản[/b]\\n• Di chuyển: [color=#ffe08a]W / A / S / D[/color]\\n• Chém: [color=#ffe08a]Chuột trái[/color]  |  Phóng lợn: [color=#ffe08a]Chuột phải[/color]\\n• Né/lăn: [color=#ffe08a]Space[/color]  |  Ba lô: [color=#ffe08a]Tab[/color]\\n• Tương tác (Hub): [color=#ffe08a]E[/color]  |  Rút khỏi Map: [color=#ffe08a]R[/color]\\n• [b]Vật phẩm (Giữ phím + Cuộn chuột):[/b]\\n   - [color=#ffe08a]Q[/color]: Chọn Ớt (thả ra sau 0.2s để dùng)\\n   - [color=#ffe08a]E[/color]: Chọn Thịt hồi máu\\n   - [color=#ffe08a]R[/color]: Chọn Rau hồi máu\\n   - [color=#ffe08a]F[/color]: Chọn Thuốc lào\\n• Tổng tấn công (Cậu Vàng): [color=#ffe08a]Z[/color]`);

fs.writeFileSync('scripts/main/start_menu.gd', start, 'utf8');

console.log("start_menu.gd updated!");
