from __future__ import annotations

import argparse
import json
from pathlib import Path
from typing import Any


def load_spec(path: Path) -> dict[str, Any]:
    text = path.read_text(encoding="utf-8")
    if path.suffix.lower() in {".yaml", ".yml"}:
        try:
            import yaml  # type: ignore
        except ImportError as exc:
            raise SystemExit("Para leer YAML instala PyYAML o usa JSON.") from exc
        data = yaml.safe_load(text)
    else:
        data = json.loads(text)
    if not isinstance(data, dict):
        raise SystemExit("La especificación debe ser un objeto JSON o YAML.")
    return data


def ident(name: str) -> str:
    cleaned = []
    for ch in name.lower():
        if ch.isalnum() or ch == "_":
            cleaned.append(ch)
        else:
            cleaned.append("_")
    out = "".join(cleaned).strip("_")
    if not out:
        return "pipeline"
    if out[0].isdigit():
        return f"p_{out}"
    return out


def emit_header(name: str) -> list[str]:
    return [
        "library ieee;",
        "use ieee.std_logic_1164.all;",
        "use ieee.numeric_std.all;",
        "",
        "library work;",
        "use work.vision_math_pkg.all;",
        "",
        f"entity {name} is",
        "  generic (",
        "    IMAGE_WIDTH : positive := 640",
        "  );",
        "  port (",
        "    clk       : in  std_logic;",
        "    rst       : in  std_logic;",
        "    in_valid  : in  std_logic;",
        "    in_pixel  : in  std_logic_vector(7 downto 0);",
        "    out_valid : out std_logic;",
        "    out_pixel : out std_logic_vector(7 downto 0)",
        "  );",
        "end entity;",
        "",
        f"architecture rtl of {name} is",
    ]


def emit_window_signals(prefix: str) -> list[str]:
    ports = ["p00", "p01", "p02", "p10", "p11", "p12", "p20", "p21", "p22"]
    return [f"  signal {prefix}_{p} : std_logic_vector(7 downto 0);" for p in ports]


def emit_window_instance(stage: str, input_valid: str, input_pixel: str) -> list[str]:
    ports = ["p00", "p01", "p02", "p10", "p11", "p12", "p20", "p21", "p22"]
    lines = [
        f"  {stage}_u : entity work.window3x3",
        "    generic map (",
        "      IMAGE_WIDTH => IMAGE_WIDTH,",
        "      PIXEL_BITS => 8",
        "    )",
        "    port map (",
        "      clk => clk,",
        "      rst => rst,",
        f"      in_valid => {input_valid},",
        f"      in_pixel => {input_pixel},",
        f"      out_valid => {stage}_valid,",
    ]
    for p in ports:
        suffix = "," if p != ports[-1] else ""
        lines.append(f"      {p} => {stage}_{p}{suffix}")
    lines += ["    );", ""]
    return lines


def emit_sobel_instance(stage: str, window_stage: str) -> list[str]:
    ports = ["p00", "p01", "p02", "p10", "p11", "p12", "p20", "p21", "p22"]
    lines = [
        f"  {stage}_u : entity work.sobel3x3",
        "    port map (",
    ]
    for p in ports:
        lines.append(f"      {p} => {window_stage}_{p},")
    lines += [
        f"      gx => {stage}_gx,",
        f"      gy => {stage}_gy,",
        f"      mag => {stage}_mag",
        "    );",
        "",
    ]
    return lines


def emit_retinex_instance(stage: str, window_stage: str, gain: int, lift: int) -> list[str]:
    ports = ["p00", "p01", "p02", "p10", "p11", "p12", "p20", "p21", "p22"]
    lines = [
        f"  {stage}_u : entity work.retinex_lite3x3",
        "    generic map (",
        f"      DETAIL_GAIN => {gain},",
        f"      BLACK_LIFT => {lift}",
        "    )",
        "    port map (",
    ]
    for p in ports:
        lines.append(f"      {p} => {window_stage}_{p},")
    lines += [
        f"      y => {stage}_pixel",
        "    );",
        "",
    ]
    return lines


def generate(spec: dict[str, Any]) -> str:
    name = ident(str(spec.get("name", "generated_pipeline")))
    stages = spec.get("stages", [])
    if not isinstance(stages, list) or not stages:
        raise SystemExit("La especificación necesita una lista no vacía de etapas.")

    lines = emit_header(name)
    declarations: list[str] = []
    instances: list[str] = []
    last_window: str | None = None
    last_valid = "in_valid"
    last_pixel = "in_pixel"
    final_pixel = "in_pixel"

    for index, raw_stage in enumerate(stages):
        if not isinstance(raw_stage, dict):
            raise SystemExit(f"Etapa {index} inválida.")
        stage_type = str(raw_stage.get("type", ""))
        stage_name = ident(str(raw_stage.get("name", f"s{index}_{stage_type}")))

        if stage_type == "window3x3":
            declarations.append(f"  signal {stage_name}_valid : std_logic;")
            declarations.extend(emit_window_signals(stage_name))
            instances.extend(emit_window_instance(stage_name, last_valid, last_pixel))
            last_window = stage_name
            last_valid = f"{stage_name}_valid"
        elif stage_type == "sobel3x3":
            if last_window is None:
                raise SystemExit("sobel3x3 necesita una etapa window3x3 previa.")
            declarations.append(f"  signal {stage_name}_gx : signed(11 downto 0);")
            declarations.append(f"  signal {stage_name}_gy : signed(11 downto 0);")
            declarations.append(f"  signal {stage_name}_mag : std_logic_vector(7 downto 0);")
            instances.extend(emit_sobel_instance(stage_name, last_window))
            final_pixel = f"{stage_name}_mag"
        elif stage_type == "retinex_lite3x3":
            if last_window is None:
                raise SystemExit("retinex_lite3x3 necesita una etapa window3x3 previa.")
            gain = int(raw_stage.get("detail_gain", 2))
            lift = int(raw_stage.get("black_lift", 4))
            declarations.append(f"  signal {stage_name}_pixel : std_logic_vector(7 downto 0);")
            instances.extend(emit_retinex_instance(stage_name, last_window, gain, lift))
            final_pixel = f"{stage_name}_pixel"
        else:
            raise SystemExit(f"Tipo de etapa no soportado: {stage_type}")

    lines.extend(declarations)
    lines += ["begin", ""]
    lines.extend(instances)
    lines += [
        f"  out_valid <= {last_valid};",
        f"  out_pixel <= {final_pixel};",
        "end architecture;",
        "",
    ]
    return "\n".join(lines)


def main() -> None:
    parser = argparse.ArgumentParser(description="Genera pipelines VHDL de visión.")
    parser.add_argument("spec", type=Path)
    parser.add_argument("-o", "--output", type=Path)
    args = parser.parse_args()

    spec = load_spec(args.spec)
    vhdl = generate(spec)
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(vhdl, encoding="utf-8")
    else:
        print(vhdl)


if __name__ == "__main__":
    main()

