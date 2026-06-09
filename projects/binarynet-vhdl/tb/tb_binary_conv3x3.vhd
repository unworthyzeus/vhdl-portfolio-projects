library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_binary_conv3x3 is
end entity;

architecture sim of tb_binary_conv3x3 is
  signal pixels : std_logic_vector(8 downto 0);
  signal weights : std_logic_vector(8 downto 0);
  signal activation : std_logic;
  signal match_count : unsigned(3 downto 0);
begin
  dut : entity work.binary_conv3x3
    generic map (
      THRESHOLD => 5
    )
    port map (
      pixels => pixels,
      weights => weights,
      activation => activation,
      match_count => match_count
    );

  process
  begin
    pixels <= "111000111";
    weights <= "111000111";
    wait for 1 ns;
    assert match_count = to_unsigned(9, 4) report "full match count is incorrect" severity failure;
    assert activation = '1' report "expected activation" severity failure;

    weights <= "000111000";
    wait for 1 ns;
    assert match_count = to_unsigned(0, 4) report "zero match count is incorrect" severity failure;
    assert activation = '0' report "unexpected activation" severity failure;

    pixels <= "111111111";
    weights <= "111110000";
    wait for 1 ns;
    assert match_count = to_unsigned(5, 4) report "threshold match count is incorrect" severity failure;
    assert activation = '1' report "threshold equality did not activate" severity failure;

    weights <= "111100000";
    wait for 1 ns;
    assert match_count = to_unsigned(4, 4) report "below threshold match count is incorrect" severity failure;
    assert activation = '0' report "below threshold activated unexpectedly" severity failure;

    wait;
  end process;
end architecture;
