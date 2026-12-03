"""Package approved artwork without repainting; preserve original seasonal source.

The opaque illustration lives in the adaptive background's central 72/108
viewport. A transparent foreground prevents the generator's 16% foreground
inset from shrinking the illustration twice. Outer mint padding permits motion.
"""
from pathlib import Path
from PIL import Image, ImageDraw

HERE = Path(__file__).resolve().parent
source = Image.open(HERE / 'selected-source.png').convert('RGB')
master = source.resize((1024, 1024), Image.Resampling.LANCZOS)
master.save(HERE / 'master-1024.png')
source.resize((512, 512), Image.Resampling.LANCZOS).save(HERE / 'play-store-512.png')
background = Image.new('RGB', (1024, 1024), source.getpixel((0, 0)))
size = round(1024 * 72 / 108)
background.paste(source.resize((size, size), Image.Resampling.LANCZOS), ((1024-size)//2,)*2)
background.save(HERE / 'adaptive-background-1024.png')
Image.new('RGBA', (1024, 1024)).save(HERE / 'adaptive-foreground-1024.png')
# Preview actual adaptive viewport with common launcher masks.
preview = Image.new('RGB', (600, 300), '#eeeeee')
for x, rounded in [(0, False), (300, True)]:
    mask = Image.new('L', (256, 256))
    draw = ImageDraw.Draw(mask)
    if rounded:
        draw.rounded_rectangle((0, 0, 255, 255), radius=56, fill=255)
    else:
        draw.ellipse((0, 0, 255, 255), fill=255)
    preview.paste(master.resize((256, 256), Image.Resampling.LANCZOS), (x+22, 22), mask)
preview.save(HERE / 'launcher-preview.png')
