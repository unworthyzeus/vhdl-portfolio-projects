library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.vision_math_pkg.all;

entity sobel3x3 is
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
    gx  : out signed(11 downto 0);
    gy  : out signed(11 downto 0);
    mag : out std_logic_vector(7 downto 0)
  );
end entity;

architecture comb of sobel3x3 is
begin
  process(all)
    variable i00, i01, i02 : integer;
    variable i10, i12      : integer;
    variable i20, i21, i22 : integer;
    variable gx_i, gy_i    : integer;
    variable mag_i         : integer;
  begin
    i00 := to_integer(unsigned(p00));
    i01 := to_integer(unsigned(p01));
    i02 := to_integer(unsigned(p02));
    i10 := to_integer(unsigned(p10));
    i12 := to_integer(unsigned(p12));
    i20 := to_integer(unsigned(p20));
    i21 := to_integer(unsigned(p21));
    i22 := to_integer(unsigned(p22));

    gx_i := -i00 + i02 - (2 * i10) + (2 * i12) - i20 + i22;
    gy_i :=  i00 + (2 * i01) + i02 - i20 - (2 * i21) - i22;
    mag_i := integer(abs_int(gx_i) + abs_int(gy_i));

    gx <= to_signed(gx_i, gx'length);
    gy <= to_signed(gy_i, gy'length);
    mag <= clamp_u8(mag_i / 2);
  end process;
end architecture;

