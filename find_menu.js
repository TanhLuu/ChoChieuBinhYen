const fs = require('fs');

let startTscn = fs.readFileSync('scenes/main/StartMenu.tscn', 'utf8');
let matches2 = startTscn.match(/text = "[^"]*"/g);
if (matches2) {
    matches2.forEach(m => console.log('StartMenu.tscn:', m));
}

let startgd = fs.readFileSync('scripts/main/deskverse_main.gd', 'utf8');
let matches3 = startgd.match(/".*?TAB.*?"/gi);
if (matches3) {
    matches3.forEach(m => console.log('deskverse_main.gd:', m));
}
