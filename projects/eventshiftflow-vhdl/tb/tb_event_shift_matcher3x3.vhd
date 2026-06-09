library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_event_shift_matcher3x3 is
end entity;

architecture sim of tb_event_shift_matcher3x3 is
  signal curr_mask : std_logic_vector(8 downto 0);
  signal prev_mask : std_logic_vector(8 downto 0);
  signal vx : signed(1 downto 0);
  signal vy : signed(1 downto 0);
  signal confidence : unsigned(3 downto 0);
begin
  dut : entity work.event_shift_matcher3x3
    port map (
      curr_mask => curr_mask,
      prev_mask => prev_mask,
      vx => vx,
      vy => vy,
      confidence => confidence
    );

  process
  begin
    prev_mask <= "000010000";
    curr_mask <= "000100000";
    wait for 1 ns;
    assert vx = to_signed(1, 2) report "vx is incorrect" severity failure;
    assert vy = to_signed(0, 2) report "vy is incorrect" severity failure;
    assert confidence = to_unsigned(1, 4) report "confidence is incorrect" severity failure;

    prev_mask <= "000010000";
    curr_mask <= "100000000";
    wait for 1 ns;
    assert vx = to_signed(1, 2) report "diagonal vx is incorrect" severity failure;
    assert vy = to_signed(1, 2) report "diagonal vy is incorrect" severity failure;
    assert confidence = to_unsigned(1, 4) report "diagonal confidence is incorrect" severity failure;

    prev_mask <= "000000000";
    curr_mask <= "000000000";
    wait for 1 ns;
    assert vx = to_signed(0, 2) report "empty vx is incorrect" severity failure;
    assert vy = to_signed(0, 2) report "empty vy is incorrect" severity failure;
    assert confidence = to_unsigned(0, 4) report "empty confidence is incorrect" severity failure;

    wait;
  end process;
end architecture;
