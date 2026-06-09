from __future__ import annotations


def qkv_dot_int8(vector: list[int], weights: list[int], bias: int = 0) -> int:
    if len(vector) != len(weights):
        raise ValueError("vector y weights deben tener la misma longitud.")
    return bias + sum(int(x) * int(w) for x, w in zip(vector, weights))


if __name__ == "__main__":
    print(qkv_dot_int8([1, 2, 3, 4], [1, -1, 2, 0], 3))

