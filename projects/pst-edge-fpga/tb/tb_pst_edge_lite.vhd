library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_pst_edge_lite is
end entity;

architecture sim of tb_pst_edge_lite is
  signal gx : signed(11 downto 0);
  signal gy : signed(11 downto 0);
  signal center_pixel : std_logic_vector(7 downto 0);
  signal edge_score : std_logic_vector(7 downto 0);
  signal edge_mask : std_logic;
  signal phase_sector : unsigned(2 downto 0);
begin
  dut : entity work.pst_edge_lite
    generic map (
      THRESHOLD => 48
    )
    port map (
      gx => gx,
      gy => gy,
      center_pixel => center_pixel,
      edge_score => edge_score,
      edge_mask => edge_mask,
      phase_sector => phase_sector
    );

  process
  begin
    gx <= to_signed(100, 12);
    gy <= to_signed(0, 12);
    center_pixel <= x"00";
    wait for 1 ns;
    assert edge_mask = '1' report "expected edge" severity failure;
    assert phase_sector = "000" report "phase sector is incorrect" severity failure;

    gx <= to_signed(1, 12);
    gy <= to_signed(1, 12);
    wait for 1 ns;
    assert edge_mask = '0' report "unexpected false edge" severity failure;

    gx <= to_signed(-80, 12);
    gy <= to_signed(0, 12);
    center_pixel <= x"00";
    wait for 1 ns;
    assert edge_mask = '1' report "negative horizontal edge was missed" severity failure;
    assert phase_sector = "100" report "negative horizontal phase sector is incorrect" severity failure;

    gx <= to_signed(0, 12);
    gy <= to_signed(70, 12);
    wait for 1 ns;
    assert phase_sector = "010" report "positive vertical phase sector is incorrect" severity failure;

    gy <= to_signed(-70, 12);
    wait for 1 ns;
    assert phase_sector = "110" report "negative vertical phase sector is incorrect" severity failure;

    wait;
  end process;
end architecture;
