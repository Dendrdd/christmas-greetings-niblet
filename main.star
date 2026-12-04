load("encoding/base64.star", "base64")
load("render.star", "render")
load("time.star", "time")

CJK_GREETING = "iVBORw0KGgoAAAANSUhEUgAAAEAAAAAgCAYAAACinX6EAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAADgSURBVGhD7ZBRCsMwDEN7u90fdp+OfaSIh+ykNNuXHpgmsq3YPY4QQgghhBBKzvfrnAXr7/bRo9I6nO82KtMVnTW839G+8Cf+bGnCR3h3uBpqXIKLcUH2/xU3kMKcO7NXe1x9d+607XDQ6lEOy+WG5nIKfdy507bAQYnLs5ZLulr2UON5JS6j3czMuVT1VTTXBfsGXe4xHMIF67XP6VrfaU4fVN5dzxZmD+gQHJKhuXHWO/WhUacX81uZmevwq8NwgS7H/NBXtNvoErNwfbwzXP4yEVyu8gohhBBCCCFM+QABSm7A5fPnBwAAAABJRU5ErkJggg=="

def main():
    now = time.now()
    minute = int(now.format("04"))
    second = int(now.format("05"))
    slot = minute * 2 + second // 30

    greetings = [
        "Merry Christmas",
        "Feliz Navidad",
        "Joyeux Noël",
        "Frohe Weihnacht",
        "Buon Natale",
        "Feliz Natal",
        "С Рождеством",
        "圣诞快乐",
    ]

    colors = ["#FF3030", "#24D66A", "#FFD447", "#FFFFFF", "#35D7E8", "#79B8FF"]
    greeting = greetings[slot % len(greetings)]
    color = colors[(slot * 5 + 2) % len(colors)]
    if slot % len(greetings) == 7:
        content = render.Image(src = base64.decode(CJK_GREETING))
    else:
        font = "5x8" if slot % len(greetings) == 6 else "CG-pixel-3x5-mono"
        content = render.Text(greeting, font = font, color = color)

    return render.Root(
        child = render.Box(
            width = 64,
            height = 32,
            color = "#000000",
            child = render.Column(
                children = [content],
                expanded = True,
                main_align = "center",
                cross_align = "center",
            ),
        ),
    )
