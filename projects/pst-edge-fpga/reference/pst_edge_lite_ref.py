from __future__ import annotations


def clamp_u8(value: int) -> int:
    return max(0, min(255, int(value)))


def pst_edge_lite(gx: int, gy: int, center: int, threshold: int = 48) -> dict[str, int]:
    ax = abs(gx)
    ay = abs(gy)
    score = ax + ay + (ax * ay) // 128
    adaptive_threshold = threshold + center // 16
    if ax >= ay:
        sector = 0 if gx >= 0 else 4
    else:
        sector = 2 if gy >= 0 else 6
    return {
        "edge_score": clamp_u8(score // 2),
        "edge_mask": int(score > adaptive_threshold),
        "phase_sector": sector,
    }


if __name__ == "__main__":
    print(pst_edge_lite(100, 0, 0))

