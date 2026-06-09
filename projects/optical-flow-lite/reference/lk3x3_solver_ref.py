from __future__ import annotations


def lk3x3(ix: list[int], iy: list[int], it: list[int]) -> dict[str, int | bool]:
    if len(ix) != 9 or len(iy) != 9 or len(it) != 9:
        raise ValueError("ix, iy and it must contain 9 elements.")

    sxx = sum(x * x for x in ix)
    syy = sum(y * y for y in iy)
    sxy = sum(x * y for x, y in zip(ix, iy))
    sxt = sum(x * t for x, t in zip(ix, it))
    syt = sum(y * t for y, t in zip(iy, it))

    det = sxx * syy - sxy * sxy
    u_num = sxy * syt - syy * sxt
    v_num = sxy * sxt - sxx * syt

    return {
        "det": det,
        "u_num": u_num,
        "v_num": v_num,
        "valid_solution": det > 256,
    }


if __name__ == "__main__":
    print(lk3x3([1] * 9, [0] * 9, [-1] * 9))
