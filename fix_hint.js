const fs = require('fs');
let b = fs.readFileSync('scripts/main/deskverse_main.gd', 'utf8');
b = b.replace(/_set_hint_text.*/g, function(match) {
    if (match.includes("Giữ [F]+Cuộn")) {
        return '';
    }
    return match;
});
fs.writeFileSync('scripts/main/deskverse_main.gd', b, 'utf8');

let readme = fs.readFileSync('README.md', 'utf8');
readme = readme.replace(/TAB.*Cậu Vàng/g, "TAB    [Z]  Cậu Vàng    Giữ [Q] 🌶️ [E] 🥩 [R] 🥬 [F] 🚬 + Cuộn: Chọn đồ");
fs.writeFileSync('README.md', readme, 'utf8');

let story = fs.readFileSync('STORY.md', 'utf8');
story = story.replace(/TAB.*Cậu Vàng/g, "TAB    [Z]  Cậu Vàng    Giữ [Q] 🌶️ [E] 🥩 [R] 🥬 [F] 🚬 + Cuộn: Chọn đồ");
fs.writeFileSync('STORY.md', story, 'utf8');
