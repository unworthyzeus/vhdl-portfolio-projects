library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_retinex_lite3x3 is
end entity;

architecture sim of tb_retinex_lite3x3 is
  signal p00, p01, p02 : std_logic_vector(7 downto 0);
  signal p10, p11, p12 : std_logic_vector(7 downto 0);
  signal p20, p21, p22 : std_logic_vector(7 downto 0);
  signal y : std_logic_vector(7 downto 0);
begin
  dut : entity work.retinex_lite3x3
    generic map (
      DETAIL_GAIN => 2,
      BLACK_LIFT => 4
    )
    port map (
      p00 => p00, p01 => p01, p02 => p02,
      p10 => p10, p11 => p11, p12 => p12,
      p20 => p20, p21 => p21, p22 => p22,
      y => y
    );

  process
  begin
    p00 <= x"0A"; p01 <= x"0A"; p02 <= x"0A";
    p10 <= x"0A"; p11 <= x"0A"; p12 <= x"0A";
    p20 <= x"0A"; p21 <= x"0A"; p22 <= x"0A";
    wait for 1 ns;
    assert y = x"0E" report "flat enhancement is incorrect" severity failure;

    p11 <= x"20";
    wait for 1 ns;
    assert unsigned(y) > to_unsigned(32, 8) report "local detail was not enhanced" severity failure;

    p00 <= x"00"; p01 <= x"00"; p02 <= x"00";
    p10 <= x"00"; p11 <= x"FF"; p12 <= x"00";
    p20 <= x"00"; p21 <= x"00"; p22 <= x"00";
    wait for 1 ns;
    assert y = x"FF" report "high saturation is incorrect" severity failure;

    p00 <= x"FF"; p01 <= x"FF"; p02 <= x"FF";
    p10 <= x"FF"; p11 <= x"00"; p12 <= x"FF";
    p20 <= x"FF"; p21 <= x"FF"; p22 <= x"FF";
    wait for 1 ns;
    assert y = x"00" report "low saturation is incorrect" severity failure;

    wait;
  end process;
end architecture;
