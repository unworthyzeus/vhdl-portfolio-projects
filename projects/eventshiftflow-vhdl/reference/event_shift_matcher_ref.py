from __future__ import annotations


HYPOTHESES = [
    (0, 0),
    (1, 0),
    (-1, 0),
    (0, 1),
    (0, -1),
    (1, 1),
    (1, -1),
    (-1, 1),
    (-1, -1),
]


def bit(mask: int, x: int, y: int) -> int:
    return (mask >> (y * 3 + x)) & 1


def match(curr_mask: int, prev_mask: int) -> tuple[int, int, int]:
    best = (0, 0, 0)
    for dx, dy in HYPOTHESES:
        score = 0
        for y in range(3):
            for x in range(3):
                px = x - dx
                py = y - dy
                if 0 <= px <= 2 and 0 <= py <= 2:
                    score += bit(curr_mask, x, y) & bit(prev_mask, px, py)
        if score > best[2]:
            best = (dx, dy, score)
    return best


if __name__ == "__main__":
    print(match(0b000100000, 0b000010000))

