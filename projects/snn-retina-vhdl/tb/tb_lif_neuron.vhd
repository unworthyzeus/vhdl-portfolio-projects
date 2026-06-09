library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_lif_neuron is
end entity;

architecture sim of tb_lif_neuron is
  signal clk : std_logic := '0';
  signal rst : std_logic := '1';
  signal in_valid : std_logic := '0';
  signal current : signed(15 downto 0) := to_signed(5, 16);
  signal leak : signed(15 downto 0) := to_signed(1, 16);
  signal threshold : signed(15 downto 0) := to_signed(8, 16);
  signal spike : std_logic;
  signal membrane : signed(15 downto 0);
begin
  clk <= not clk after 5 ns;

  dut : entity work.lif_neuron
    generic map (
      MEM_BITS => 16
    )
    port map (
      clk => clk,
      rst => rst,
      in_valid => in_valid,
      current => current,
      leak => leak,
      threshold => threshold,
      spike => spike,
      membrane => membrane
    );

  process
  begin
    wait for 12 ns;
    rst <= '0';
    in_valid <= '1';
    wait for 10 ns;
    assert membrane = to_signed(4, 16) report "membrane after first pulse is incorrect" severity failure;
    wait for 10 ns;
    assert spike = '1' report "expected spike" severity failure;
    assert membrane = to_signed(0, 16) report "membrane reset is incorrect" severity failure;
    in_valid <= '0';
    wait for 10 ns;
    assert spike = '0' report "idle spike is incorrect" severity failure;
    assert membrane = to_signed(0, 16) report "idle membrane hold is incorrect" severity failure;

    current <= to_signed(3, 16);
    in_valid <= '1';
    wait for 10 ns;
    assert spike = '0' report "unexpected spike below threshold" severity failure;
    assert membrane = to_signed(2, 16) report "subthreshold membrane is incorrect" severity failure;

    wait;
  end process;
end architecture;
