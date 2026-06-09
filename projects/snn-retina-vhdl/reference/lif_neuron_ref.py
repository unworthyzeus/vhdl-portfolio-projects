from __future__ import annotations


def step(mem: int, current: int, leak: int, threshold: int) -> tuple[int, int]:
    next_mem = mem + current - leak
    if next_mem >= threshold:
        return 0, 1
    return next_mem, 0


if __name__ == "__main__":
    mem, spike = step(0, 5, 1, 8)
    print({"membrane": mem, "spike": spike})
    mem, spike = step(mem, 5, 1, 8)
    print({"membrane": mem, "spike": spike})

