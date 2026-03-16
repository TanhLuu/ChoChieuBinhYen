const fs = require('fs');

function removeBlocks() {
    let text = fs.readFileSync('scripts/main/deskverse_main.gd', 'utf8');

    // Remove the blocks by searching for exact prefixes and removing lines until the empty line or known end

    // CHILI Block
    const chiliStart = text.indexOf('\t# Đánh dấu không có cuộn khi mới bấm');
    if (chiliStart !== -1 && text.indexOf('_use_chili', chiliStart) !== -1) {
        // We'll replace using regex with dots all to capture multiline
        text = text.replace(/\t# Đánh dấu không có cuộn khi mới bấm [\s\S]*?_chili_scrolled = false\r?\n/m, '');
    }

    // SMOKE Block
    const smokeStart = text.indexOf('\t# Đánh dấu không có cuộn khi mới bấm F');
    if (smokeStart !== -1) {
        text = text.replace(/\t# Đánh dấu không có cuộn khi mới bấm F[\s\S]*?_smoke_scrolled = false\r?\n/m, '');
    }

    // MEAT Block
    const meatStart = text.indexOf('\t# Đánh dấu không có cuộn khi mới bấm E');
    if (meatStart !== -1) {
        text = text.replace(/\t# Đánh dấu không có cuộn khi mới bấm E[\s\S]*?_meat_scrolled = false\r?\n/m, '');
    }

    // VEGGIE Block
    const veggieStart = text.indexOf('\t# Đánh dấu không có cuộn khi mới bấm R');
    if (veggieStart !== -1) {
        text = text.replace(/\t# Đánh dấu không có cuộn khi mới bấm R[\s\S]*?_veggie_scrolled = false\r?\n/m, '');
    }

    fs.writeFileSync('scripts/main/deskverse_main.gd', text, 'utf8');
    console.log('Blocks removed successfully!');
}

removeBlocks();
