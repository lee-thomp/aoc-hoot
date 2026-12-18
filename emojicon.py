import sys
from fontTools.ttLib import TTFont

def char_code(font, character):
    return font.getBestCmap().get(ord(character))

if __name__ == "__main__":
    path = sys.argv[1]
    character = sys.argv[2]
    out = sys.argv[3]

    font = TTFont(path)
    code = char_code(font, character)

    with open(out, "wb") as f:
        f.write(font["CBDT"].strikeData[0][code].imageData)
