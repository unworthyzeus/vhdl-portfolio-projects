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

  type int4_t is array (0 to 3) of integer;

  function pack4(values : int4_t) return std_logic_vector is
    variable out_v : std_logic_vector(31 downto 0);
  begin
    for i in 0 to 3 loop
      out_v(((i + 1) * 8) - 1 downto i * 8) := std_logic_vector(to_signed(values(i), 8));
    end loop;
    return out_v;
  end function;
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
    vector_flat <= pack4((1, 2, 3, 4));
    weight_flat <= pack4((1, -1, 2, 0));
    bias <= to_signed(3, 32);
    wait for 1 ns;
    assert result = to_signed(8, 32) report "dot product is incorrect" severity failure;

    vector_flat <= pack4((-1, -2, 3, 4));
    weight_flat <= pack4((5, -6, -7, 8));
    bias <= to_signed(-3, 32);
    wait for 1 ns;
    assert result = to_signed(15, 32) report "signed dot product is incorrect" severity failure;

    vector_flat <= pack4((127, 127, 127, 127));
    weight_flat <= pack4((127, 127, 127, 127));
    bias <= to_signed(0, 32);
    wait for 1 ns;
    assert result = to_signed(64516, 32) report "large positive dot product is incorrect" severity failure;

    wait;
  end process;
end architecture;
