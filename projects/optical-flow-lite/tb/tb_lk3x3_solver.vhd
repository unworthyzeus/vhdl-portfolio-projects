library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_lk3x3_solver is
end entity;

architecture sim of tb_lk3x3_solver is
  constant GRAD_BITS : positive := 10;
  signal ix_flat : std_logic_vector((9 * GRAD_BITS) - 1 downto 0);
  signal iy_flat : std_logic_vector((9 * GRAD_BITS) - 1 downto 0);
  signal it_flat : std_logic_vector((9 * GRAD_BITS) - 1 downto 0);
  signal det : signed(31 downto 0);
  signal u_num : signed(31 downto 0);
  signal v_num : signed(31 downto 0);
  signal valid_solution : std_logic;

  function pack9(value : integer) return std_logic_vector is
    variable out_v : std_logic_vector((9 * GRAD_BITS) - 1 downto 0);
  begin
    for i in 0 to 8 loop
      out_v(((i + 1) * GRAD_BITS) - 1 downto i * GRAD_BITS) :=
        std_logic_vector(to_signed(value, GRAD_BITS));
    end loop;
    return out_v;
  end function;
begin
  dut : entity work.lk3x3_solver
    generic map (
      GRAD_BITS => GRAD_BITS,
      OUT_BITS => 32
    )
    port map (
      ix_flat => ix_flat,
      iy_flat => iy_flat,
      it_flat => it_flat,
      det => det,
      u_num => u_num,
      v_num => v_num,
      valid_solution => valid_solution
    );

  process
  begin
    ix_flat <= pack9(1);
    iy_flat <= pack9(0);
    it_flat <= pack9(-1);
    wait for 1 ns;
    assert det = to_signed(0, 32) report "determinante uniforme incorrecto" severity failure;
    assert valid_solution = '0' report "sistema mal condicionado marcado como válido" severity failure;
    wait;
  end process;
end architecture;

