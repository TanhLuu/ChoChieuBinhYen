import re

def process_meat():
    with open('assets/art/hub/stall_meat_custom.svg', 'r', encoding='utf-8') as f:
        data = f.read()
    data = data.replace('<g id="awning"', '<g id="awning" transform="rotate(12, 400, 200) translate(0, 180)"')
    data = data.replace('<g id="signboard"', '<g id="signboard" transform="rotate(-18, 400, 100) translate(30, 250)"')
    data = data.replace('<g id="hanging-meats"', '<g id="hanging-meats" transform="rotate(35, 300, 300) translate(50, 100)"')
    data = data.replace('<g id="trays"', '<g id="trays" transform="rotate(-5, 400, 350) translate(0, 50)"')
    data = data.replace('<g id="chopping-board"', '<g id="chopping-board" transform="rotate(45, 500, 350) translate(20, 60)"')
    data = re.sub(r'<rect ([^>]*)width="14"', r'<rect \1width="14" transform="rotate(-15, 250, 400) translate(0, 50)"', data)
    data = re.sub(r'<rect ([^>]*)width="18"', r'<rect \1width="18" transform="rotate(70, 560, 400)"', data)
    with open('assets/art/hub/stall_meat_collapsed.svg', 'w', encoding='utf-8') as f:
        f.write(data)

def process_veggie():
    with open('assets/art/hub/stall_veggie_custom.svg', 'r', encoding='utf-8') as f:
        data = f.read()
    data = data.replace('<g id="roof"', '<g id="roof" transform="rotate(-15, 400, 200) translate(-30, 150)"')
    data = data.replace('<g id="signboard"', '<g id="signboard" transform="rotate(20, 400, 100) translate(-20, 280)"')
    data = data.replace('<g id="shelves"', '<g id="shelves" transform="rotate(8, 400, 350) translate(0, 40)"')
    data = data.replace('<g id="top-shelf-items"', '<g id="top-shelf-items" transform="rotate(15, 400, 300) translate(20, 60)"')
    data = data.replace('<g id="bottom-shelf-items"', '<g id="bottom-shelf-items" transform="rotate(-5, 400, 400) translate(-10, 30)"')
    with open('assets/art/hub/stall_veggie_collapsed.svg', 'w', encoding='utf-8') as f:
        f.write(data)

def process_tea():
    with open('assets/art/hub/tea_shop_custom.svg', 'r', encoding='utf-8') as f:
        data = f.read()
    data = data.replace('<g id="roof"', '<g id="roof" transform="rotate(12, 400, 200) translate(0, 100)"')
    data = data.replace('<g id="signboard"', '<g id="signboard" transform="rotate(-25, 400, 100) translate(40, 220)"')
    data = data.replace('<g id="blue-chair-1"', '<g id="blue-chair-1" transform="rotate(-60, 120, 440) translate(30, 40)"')
    data = data.replace('<g id="red-chair-1"', '<g id="red-chair-1" transform="rotate(75, 620, 440) translate(-20, 30)"')
    data = data.replace('<g id="blue-chair-2"', '<g id="blue-chair-2" transform="rotate(90, 260, 475) translate(10, 50)"')
    data = data.replace('<g id="red-chair-2"', '<g id="red-chair-2" transform="rotate(-45, 420, 465) translate(-10, 20)"')
    data = data.replace('<g id="table-items"', '<g id="table-items" transform="rotate(15, 400, 350) translate(10, 40)"')
    data = data.replace('<g id="dieu-cay"', '<g id="dieu-cay" transform="rotate(60, 480, 260) translate(10, 90)"')
    with open('assets/art/hub/tea_shop_collapsed.svg', 'w', encoding='utf-8') as f:
        f.write(data)

process_meat()
process_veggie()
process_tea()
print('Done!')
