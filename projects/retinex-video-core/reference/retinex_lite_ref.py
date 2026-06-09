from __future__ import annotations


def clamp_u8(value: int) -> int:
    return max(0, min(255, int(value)))


def retinex_lite3x3(window: list[int], detail_gain: int = 2, black_lift: int = 4) -> int:
    if len(window) != 9:
        raise ValueError("The window must contain 9 pixels.")
    blur = (sum(window) + 4) // 9
    center = window[4]
    return clamp_u8(center + detail_gain * (center - blur) + black_lift)


if __name__ == "__main__":
    print(retinex_lite3x3([10] * 9))
