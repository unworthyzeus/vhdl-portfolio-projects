library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package vision_math_pkg is
  function clog2(n : positive) return natural;
  function abs_int(x : integer) return natural;
  function clamp_u8(x : integer) return std_logic_vector;
  function clamp_signed(x : integer; bits : positive) return signed;
end package;

package body vision_math_pkg is
  function clog2(n : positive) return natural is
    variable v : natural := n - 1;
    variable r : natural := 0;
  begin
    while v > 0 loop
      v := v / 2;
      r := r + 1;
    end loop;
    return r;
  end function;

  function abs_int(x : integer) return natural is
  begin
    if x < 0 then
      return natural(-x);
    end if;
    return natural(x);
  end function;

  function clamp_u8(x : integer) return std_logic_vector is
    variable y : integer := x;
  begin
    if y < 0 then
      y := 0;
    elsif y > 255 then
      y := 255;
    end if;
    return std_logic_vector(to_unsigned(y, 8));
  end function;

  function clamp_signed(x : integer; bits : positive) return signed is
    variable lo : integer;
    variable hi : integer;
    variable y  : integer := x;
  begin
    if bits >= 30 then
      return to_signed(x, bits);
    end if;

    lo := -(2 ** (bits - 1));
    hi := (2 ** (bits - 1)) - 1;

    if y < lo then
      y := lo;
    elsif y > hi then
      y := hi;
    end if;
    return to_signed(y, bits);
  end function;
end package body;
