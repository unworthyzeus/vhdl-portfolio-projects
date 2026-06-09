library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_xnor_popcount is
end entity;

architecture sim of tb_xnor_popcount is
  signal a : std_logic_vector(7 downto 0);
  signal b : std_logic_vector(7 downto 0);
  signal count : unsigned(3 downto 0);
begin
  dut : entity work.xnor_popcount
    generic map (
      N => 8,
      COUNT_BITS => 4
    )
    port map (
      a => a,
      b => b,
      count => count
    );

  process
  begin
    a <= "11110000";
    b <= "11001100";
    wait for 1 ns;
    assert count = to_unsigned(4, 4) report "mixed popcount is incorrect" severity failure;

    b <= "00001111";
    wait for 1 ns;
    assert count = to_unsigned(0, 4) report "inverted popcount is incorrect" severity failure;

    b <= "11110000";
    wait for 1 ns;
    assert count = to_unsigned(8, 4) report "full popcount is incorrect" severity failure;

    wait;
  end process;
end architecture;

