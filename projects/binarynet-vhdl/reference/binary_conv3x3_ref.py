from __future__ import annotations


def binary_conv3x3(pixels: list[int], weights: list[int], threshold: int = 5) -> tuple[int, int]:
    if len(pixels) != 9 or len(weights) != 9:
        raise ValueError("pixels and weights must contain 9 elements.")
    count = sum(1 for p, w in zip(pixels, weights) if int(p) == int(w))
    return int(count >= threshold), count


if __name__ == "__main__":
    activation, count = binary_conv3x3([1, 1, 1, 0, 0, 0, 1, 1, 1], [1, 1, 1, 0, 0, 0, 1, 1, 1])
    print({"activation": activation, "count": count})
