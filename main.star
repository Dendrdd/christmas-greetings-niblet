load("encoding/base64.star", "base64")
load("render.star", "render")
load("time.star", "time")

CJK_GREETING = "iVBORw0KGgoAAAANSUhEUgAAAEAAAAAgCAYAAACinX6EAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAFFSURBVGhD5ZRBDsMwCATzu/5f6n/SkyVrd7GdsPTCYRQzmAjsKNd1XXdzSHSDRDdIpLm/nyOwBt/zJ0hYWA0U5fCAxj50Uf1LSNhQjSoX5XaxCRJW8CYxH6FuGmMTJKzgp6uGUDm1VrUGSKTYDbvag2scXNUYIFHCSdO4Rx0A1hggUcJJ8zho9DRDIs38qe7AupOnGRIlnDQ/H8q8Hw/t5F0PIFHCrmkcvmDQCBIp8KZ2RPUYI1iXgEQ3SHSDRDdIdIOEBfWjUm5H4c9vQMKCala5OReBe82QSIPN40BqMIz/CIk0OPzs1VrFkSuARAo1OOZwreLIFUAiReYATsH3JiFhYT6IFVin3lEMCQuq+adDR2szJCxgwyNGr/acxiZIWMDbw3i1/6lLQsLCfOPYNDrMv/UvIWFhDBk1G+XmOpUvgEQrfvZWyPrcxR3/AAAAAElFTkSuQmCC"
RUSSIAN_GREETING = "iVBORw0KGgoAAAANSUhEUgAAAEAAAAAgCAYAAACinX6EAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAADqSURBVGhD7ZTRCsIwEAT7/z+tCIaus3eloo3S7cHQ3Nwmkjy4LMtyC8dEGibSMDEFLc4mY+JweGn2kzFxOD++MDFxONcDXA8Q/h/wQIuzyZhIw0QaJtIwkYaJNEykYSINE2msDasIn5G14aXZn5S14YWrXt1Y88t859VVvqoqx3znqrk9gBZn3brKa475d9ZbfbeHa83r7IkfXMFDu1nluVeL2QrOuJcZrkdf7fv4AbT25nk2PTNd3+2p1vwKfnDHKOb51axWNds6n7+zJ0c/en6F10O+BX+I/R9hIg0TaZhIw0QaJtIwEcUdG/mL8yUIM44AAAAASUVORK5CYII="

GREETINGS = [
    ("Merry", "Christmas"),
    ("Feliz", "Navidad"),
    ("Joyeux", "Noël"),
    ("Frohe", "Weihnacht"),
    ("Buon", "Natale"),
    ("Feliz", "Natal"),
    ("", ""),
    ("", ""),
]

COLORS = [
    "#FFD447",
    "#24D66A",
    "#35D7E8",
    "#FF3030",
    "#79B8FF",
    "#24D66A",
    "#FFFFFF",
    "#FFD447",
]

def _text_frame(line_one, line_two, color):
    return render.Root(
        delay = 5000,
        child = render.Box(
            width = 64,
            height = 32,
            color = "#000000",
            child = render.Column(
                children = [
                    render.Text(content = line_one, font = "6x13", color = color),
                    render.Text(content = line_two, font = "6x13", color = color),
                ],
                expanded = True,
                main_align = "center",
                cross_align = "center",
            ),
        ),
    )

def _image_frame(image_data):
    return render.Root(
        delay = 5000,
        child = render.Box(
            width = 64,
            height = 32,
            color = "#000000",
            child = render.Image(src = base64.decode(image_data), width = 64, height = 32),
        ),
    )

def main():
    now = time.now()
    minute = int(now.format("04"))
    second = int(now.format("05"))
    first_slot = ((minute * 60 + second) // 5) % len(GREETINGS)

    frames = []
    for offset in range(0, len(GREETINGS)):
        language = (first_slot + offset) % len(GREETINGS)
        if language == 6:
            frames.append(_image_frame(RUSSIAN_GREETING))
        elif language == 7:
            frames.append(_image_frame(CJK_GREETING))
        else:
            line_one, line_two = GREETINGS[language]
            frames.append(_text_frame(line_one, line_two, COLORS[language]))
    return frames

