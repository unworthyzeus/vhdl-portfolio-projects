library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_qkv_dot_int8 is
end entity;

architecture sim of tb_qkv_dot_int8 is
  signal vector_flat : std_logic_vector(31 downto 0);
  signal weight_flat : std_logic_vector(31 downto 0);
  signal bias : signed(31 downto 0);
  signal result : signed(31 downto 0);
begin
  dut : entity work.qkv_dot_int8
    generic map (
      LENGTH => 4,
      ACC_BITS => 32
    )
    port map (
      vector_flat => vector_flat,
      weight_flat => weight_flat,
      bias => bias,
      result => result
    );

  process
  begin
    vector_flat <= std_logic_vector(to_signed(4, 8)) &
                   std_logic_vector(to_signed(3, 8)) &
                   std_logic_vector(to_signed(2, 8)) &
                   std_logic_vector(to_signed(1, 8));
    weight_flat <= std_logic_vector(to_signed(0, 8)) &
                   std_logic_vector(to_signed(2, 8)) &
                   std_logic_vector(to_signed(-1, 8)) &
                   std_logic_vector(to_signed(1, 8));
    bias <= to_signed(3, 32);
    wait for 1 ns;
    assert result = to_signed(8, 32) report "dot product is incorrect" severity failure;
    wait;
  end process;
end architecture;
