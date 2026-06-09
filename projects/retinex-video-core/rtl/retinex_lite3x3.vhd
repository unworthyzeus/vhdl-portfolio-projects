library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.vision_math_pkg.all;

entity retinex_lite3x3 is
  generic (
    DETAIL_GAIN : integer := 2;
    BLACK_LIFT  : integer := 4
  );
  port (
    p00 : in std_logic_vector(7 downto 0);
    p01 : in std_logic_vector(7 downto 0);
    p02 : in std_logic_vector(7 downto 0);
    p10 : in std_logic_vector(7 downto 0);
    p11 : in std_logic_vector(7 downto 0);
    p12 : in std_logic_vector(7 downto 0);
    p20 : in std_logic_vector(7 downto 0);
    p21 : in std_logic_vector(7 downto 0);
    p22 : in std_logic_vector(7 downto 0);
    y   : out std_logic_vector(7 downto 0)
  );
end entity;

architecture comb of retinex_lite3x3 is
begin
  process(all)
    variable sum_i : integer;
    variable blur_i : integer;
    variable center_i : integer;
    variable detail_i : integer;
    variable out_i : integer;
  begin
    sum_i :=
      to_integer(unsigned(p00)) + to_integer(unsigned(p01)) + to_integer(unsigned(p02)) +
      to_integer(unsigned(p10)) + to_integer(unsigned(p11)) + to_integer(unsigned(p12)) +
      to_integer(unsigned(p20)) + to_integer(unsigned(p21)) + to_integer(unsigned(p22));

    blur_i := (sum_i + 4) / 9;
    center_i := to_integer(unsigned(p11));
    detail_i := center_i - blur_i;

    out_i := center_i + (DETAIL_GAIN * detail_i) + BLACK_LIFT;
    y <= clamp_u8(out_i);
  end process;
end architecture;

