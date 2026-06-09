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
  signal det : signed(63 downto 0);
  signal u_num : signed(63 downto 0);
  signal v_num : signed(63 downto 0);
  signal valid_solution : std_logic;

  type int9_t is array (0 to 8) of integer;

  function pack9(value : integer) return std_logic_vector is
    variable out_v : std_logic_vector((9 * GRAD_BITS) - 1 downto 0);
  begin
    for i in 0 to 8 loop
      out_v(((i + 1) * GRAD_BITS) - 1 downto i * GRAD_BITS) :=
        std_logic_vector(to_signed(value, GRAD_BITS));
    end loop;
    return out_v;
  end function;

  function pack9_values(values : int9_t) return std_logic_vector is
    variable out_v : std_logic_vector((9 * GRAD_BITS) - 1 downto 0);
  begin
    for i in 0 to 8 loop
      out_v(((i + 1) * GRAD_BITS) - 1 downto i * GRAD_BITS) :=
        std_logic_vector(to_signed(values(i), GRAD_BITS));
    end loop;
    return out_v;
  end function;
begin
  dut : entity work.lk3x3_solver
    generic map (
      GRAD_BITS => GRAD_BITS,
      OUT_BITS => 64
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
    assert det = to_signed(0, 64) report "uniform determinant is incorrect" severity failure;
    assert valid_solution = '0' report "poorly conditioned system marked as valid" severity failure;

    ix_flat <= pack9_values((10, 0, 10, 0, 10, 0, 10, 0, 10));
    iy_flat <= pack9_values((0, 10, 0, 10, 0, 10, 0, 10, 0));
    it_flat <= pack9(-5);
    wait for 1 ns;
    assert det = to_signed(200000, 64) report "valid determinant is incorrect" severity failure;
    assert u_num = to_signed(100000, 64) report "u numerator is incorrect" severity failure;
    assert v_num = to_signed(100000, 64) report "v numerator is incorrect" severity failure;
    assert valid_solution = '1' report "valid system rejected" severity failure;

    ix_flat <= pack9(10);
    iy_flat <= pack9(10);
    it_flat <= pack9(-5);
    wait for 1 ns;
    assert det = to_signed(0, 64) report "correlated determinant is incorrect" severity failure;
    assert valid_solution = '0' report "singular system marked as valid" severity failure;

    wait;
  end process;
end architecture;
