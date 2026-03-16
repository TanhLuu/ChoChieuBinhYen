const fs = require('fs');
let r = fs.readFileSync('README.md', 'utf8');

r = r.replace(/\| \`F\` \| Hút thuốc lào.*/g,
  '| `Giữ Q/E/R/F + Cuộn Chuột` | Chọn vật phẩm: `Q` (Ớt), `E` (Thịt), `R` (Rau), `F` (Thuốc lào) |');

fs.writeFileSync('README.md', r, 'utf8');
console.log('Fixed README table!');
