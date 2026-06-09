library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.vision_math_pkg.all;

entity qkv_dot_int8 is
  generic (
    LENGTH   : positive := 16;
    ACC_BITS : positive := 32
  );
  port (
    vector_flat : in  std_logic_vector((LENGTH * 8) - 1 downto 0);
    weight_flat : in  std_logic_vector((LENGTH * 8) - 1 downto 0);
    bias        : in  signed(ACC_BITS - 1 downto 0);
    result      : out signed(ACC_BITS - 1 downto 0)
  );
end entity;

architecture comb of qkv_dot_int8 is
begin
  process(all)
    variable acc : integer;
    variable x_i : integer;
    variable w_i : integer;
    variable lo  : natural;
    variable hi  : natural;
  begin
    acc := to_integer(bias);
    for i in 0 to LENGTH - 1 loop
      lo := i * 8;
      hi := lo + 7;
      x_i := to_integer(signed(vector_flat(hi downto lo)));
      w_i := to_integer(signed(weight_flat(hi downto lo)));
      acc := acc + (x_i * w_i);
    end loop;
    result <= clamp_signed(acc, ACC_BITS);
  end process;
end architecture;

