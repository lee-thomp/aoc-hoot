import sys
from fontTools.ttLib import TTFont

def char_code(font, character):
    # Get the glyph name of our character according to the best cmap available
    return font.getBestCmap().get(ord(character))

def write_char(font_path, character, out_png):
    font = TTFont(font_path)
    code = char_code(font, character)

    with open(out_png, "wb") as f:
        # Noto Color Emoji is made of raster PNGs supposedly so 'CBDT' is safe
        # to grab here; also the font only has one 'strike' to worry about
        f.write(font["CBDT"].strikeData[0][code].imageData)

if __name__ == "__main__":
    (path, character, out) = sys.argv[1:1+3]

    write_char(path, character, out)
