"""Generate clearly-labelled DEMO placeholder screenshots for each project.
Usage: python3 scripts/make_demo_images.py assets/images/projects
"""
import os, sys
from PIL import Image, ImageDraw, ImageFont

OUT = sys.argv[1]
F = '/usr/share/fonts/opentype/inter/'
def font(w, s):
    try:
        return ImageFont.truetype(F + {'b': 'Inter-SemiBold.otf', 'r': 'Inter-Regular.otf', 'm': 'Inter-Medium.otf'}[w], s)
    except OSError:
        return ImageFont.load_default(s)

def hexrgb(h):
    h = h.lstrip('#'); return tuple(int(h[i:i+2], 16) for i in (0, 2, 4))

def mix(a, b, t):
    return tuple(int(a[i] + (b[i]-a[i])*t) for i in range(3))

WHITE = (255, 255, 255); INK = (26, 26, 26); MUTED = (120, 120, 120)
LINE = (229, 224, 216); BLOCK = (236, 233, 227)

PROJECTS = {
    'hallmark':       ('Hallmark',     '#0E7490', 'p', ['Open shifts', 'Registration', 'Terms & conditions', 'Shift reminder']),
    'gold_agent':     ('Gold Alert',   '#B7791F', 'l', ['Daily email report', 'Scheduled run', 'Price alert']),
    'shop_ledger':    ('ShopLedger',   '#2F855A', 'p', ['New bill', 'Bills', 'Projects', 'Bill details']),
    'inflow_care':    ('Inflow Care',  '#2B6CB0', 'l', ['Dashboard', 'List view', 'Details']),
    'storage_master': ('StorageMaster','#6B46C1', 'p', ['Screen 1', 'Screen 2', 'Screen 3']),
    'medrxez':        ('Medrxez',      '#C53030', 'p', ['Screen 1', 'Screen 2', 'Screen 3']),
    'mercu_hr':       ('Mercu HR',     '#2C7A7B', 'p', ['Screen 1', 'Screen 2', 'Screen 3']),
    'study_hub':      ('Study Hub',    '#D69E2E', 'p', ['Screen 1', 'Screen 2', 'Screen 3']),
}

def rr(d, box, r, fill, outline=None):
    d.rounded_rectangle(box, r, fill=fill, outline=outline, width=2 if outline else 0)

def portrait(name, accent, title, idx):
    W, H = 720, 1280
    im = Image.new('RGB', (W, H), mix(accent, WHITE, .93)); d = ImageDraw.Draw(im)
    # status bar
    d.text((40, 30), '9:41', font=font('b', 26), fill=INK)
    rr(d, (W-110, 34, W-40, 56), 6, INK)
    # app bar
    d.rectangle((0, 90, W, 210), fill=accent)
    d.text((40, 118), title, font=font('b', 40), fill=WHITE)
    d.text((40, 170), name, font=font('r', 24), fill=mix(accent, WHITE, .7))
    y = 250
    variant = idx % 4
    if variant == 0:  # list of cards
        for i in range(4):
            rr(d, (32, y, W-32, y+190), 22, WHITE, LINE)
            rr(d, (60, y+30, 260, y+52), 8, mix(accent, WHITE, .55))
            rr(d, (60, y+72, 520, y+100), 8, BLOCK)
            rr(d, (60, y+116, 400, y+138), 8, BLOCK)
            rr(d, (W-230, y+120, W-60, y+168), 12, INK if i else accent)
            y += 214
    elif variant == 1:  # form
        for i in range(5):
            rr(d, (40, y, 300, y+22), 8, BLOCK); y += 40
            rr(d, (40, y, W-40, y+84), 16, WHITE, LINE); y += 120
        rr(d, (40, H-200, W-40, H-110), 18, accent)
    elif variant == 2:  # document
        rr(d, (32, y, W-32, H-230), 22, WHITE, LINE)
        yy = y + 40
        for i in range(14):
            w = [560, 600, 520, 610, 430][i % 5]
            if i in (0, 7):
                rr(d, (64, yy, 360, yy+28), 8, mix(accent, WHITE, .5)); yy += 56; continue
            rr(d, (64, yy, 64+w, yy+18), 8, BLOCK); yy += 40
        rr(d, (40, H-190, W-40, H-110), 18, accent)
    else:  # notification / detail
        rr(d, (32, y+60, W-32, y+420), 30, WHITE, LINE)
        rr(d, (64, y+100, 110, y+146), 12, accent)
        rr(d, (130, y+110, 330, y+134), 8, BLOCK)
        rr(d, (64, y+180, 560, y+212), 8, mix(accent, WHITE, .5))
        rr(d, (64, y+232, 600, y+254), 8, BLOCK)
        rr(d, (64, y+270, 480, y+292), 8, BLOCK)
        rr(d, (64, y+330, 340, y+386), 14, INK)
        rr(d, (360, y+330, W-64, y+386), 14, WHITE, LINE)
    # demo label
    rr(d, (W/2-210, H-78, W/2+210, H-30), 24, (255, 255, 255), LINE)
    t = 'Demo image · replace me'
    tw = d.textlength(t, font=font('m', 22))
    d.text((W/2 - tw/2, H-68), t, font=font('m', 22), fill=MUTED)
    return im

def landscape(name, accent, title, idx):
    W, H = 1280, 800
    im = Image.new('RGB', (W, H), mix(accent, WHITE, .93)); d = ImageDraw.Draw(im)
    # browser chrome
    d.rectangle((0, 0, W, 56), fill=WHITE); d.line((0, 56, W, 56), fill=LINE, width=2)
    for i, col in enumerate([(237, 106, 94), (245, 191, 79), (98, 197, 84)]):
        d.ellipse((24+i*28, 20, 40+i*28, 36), fill=col)
    rr(d, (160, 14, 760, 42), 14, BLOCK)
    # sidebar
    d.rectangle((0, 57, 250, H), fill=WHITE); d.line((250, 57, 250, H), fill=LINE, width=2)
    d.text((28, 84), name, font=font('b', 26), fill=accent)
    for i in range(6):
        rr(d, (28, 150+i*52, 210, 172+i*52), 8, mix(accent, WHITE, .6) if i == idx else BLOCK)
    d.text((290, 86), title, font=font('b', 38), fill=INK)
    v = idx % 3
    if v == 0:
        for i in range(3):
            rr(d, (290+i*320, 160, 580+i*320, 300), 18, WHITE, LINE)
            rr(d, (320+i*320, 190, 420+i*320, 210), 8, BLOCK)
            rr(d, (320+i*320, 230, 500+i*320, 264), 8, mix(accent, WHITE, .4))
        rr(d, (290, 330, W-50, H-110), 18, WHITE, LINE)
        pts = [(330, 600), (450, 540), (570, 570), (690, 470), (810, 500), (930, 420), (1050, 440), (1180, 380)]
        d.line(pts, fill=accent, width=6, joint='curve')
    elif v == 1:
        rr(d, (290, 160, W-50, H-110), 18, WHITE, LINE)
        for i in range(7):
            yy = 200 + i*64
            rr(d, (330, yy, 520, yy+22), 8, BLOCK)
            rr(d, (600, yy, 860, yy+22), 8, BLOCK)
            rr(d, (W-260, yy-6, W-100, yy+28), 14, mix(accent, WHITE, .6 if i % 2 else .3))
            if i < 6: d.line((330, yy+42, W-90, yy+42), fill=LINE, width=2)
    else:
        rr(d, (290, 160, 820, H-110), 18, WHITE, LINE)
        for i in range(8):
            rr(d, (330, 200+i*48, 330+[420, 380, 440, 300][i % 4], 220+i*48), 8, BLOCK)
        rr(d, (850, 160, W-50, 420), 18, accent)
        d.text((880, 190), 'Alert', font=font('b', 30), fill=WHITE)
        rr(d, (880, 250, 1180, 272), 8, mix(accent, WHITE, .5))
        rr(d, (880, 290, 1120, 312), 8, mix(accent, WHITE, .5))
    t = 'Demo image · replace me'
    tw = d.textlength(t, font=font('m', 22))
    rr(d, (W/2-tw/2-24, H-70, W/2+tw/2+24, H-24), 23, WHITE, LINE)
    d.text((W/2 - tw/2, H-60), t, font=font('m', 22), fill=MUTED)
    return im

for slug, (name, color, orient, titles) in PROJECTS.items():
    os.makedirs(os.path.join(OUT, slug), exist_ok=True)
    for i, t in enumerate(titles):
        im = (portrait if orient == 'p' else landscape)(name, hexrgb(color), t, i)
        im.save(os.path.join(OUT, slug, f'{i+1}.png'), optimize=True)
print('ok')
