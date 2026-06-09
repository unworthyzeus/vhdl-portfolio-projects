library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity lk3x3_solver is
  generic (
    GRAD_BITS : positive := 10;
    OUT_BITS  : positive := 64
  );
  port (
    ix_flat : in std_logic_vector((9 * GRAD_BITS) - 1 downto 0);
    iy_flat : in std_logic_vector((9 * GRAD_BITS) - 1 downto 0);
    it_flat : in std_logic_vector((9 * GRAD_BITS) - 1 downto 0);
    det     : out signed(OUT_BITS - 1 downto 0);
    u_num   : out signed(OUT_BITS - 1 downto 0);
    v_num   : out signed(OUT_BITS - 1 downto 0);
    valid_solution : out std_logic
  );
end entity;

architecture comb of lk3x3_solver is
begin
  process(all)
    variable sxx : signed(OUT_BITS - 1 downto 0);
    variable syy : signed(OUT_BITS - 1 downto 0);
    variable sxy : signed(OUT_BITS - 1 downto 0);
    variable sxt : signed(OUT_BITS - 1 downto 0);
    variable syt : signed(OUT_BITS - 1 downto 0);
    variable ix_i : signed(GRAD_BITS - 1 downto 0);
    variable iy_i : signed(GRAD_BITS - 1 downto 0);
    variable it_i : signed(GRAD_BITS - 1 downto 0);
    variable lo : natural;
    variable hi : natural;
    variable det_i : signed(OUT_BITS - 1 downto 0);
    variable u_i : signed(OUT_BITS - 1 downto 0);
    variable v_i : signed(OUT_BITS - 1 downto 0);
  begin
    sxx := (others => '0');
    syy := (others => '0');
    sxy := (others => '0');
    sxt := (others => '0');
    syt := (others => '0');

    for i in 0 to 8 loop
      lo := i * GRAD_BITS;
      hi := lo + GRAD_BITS - 1;
      ix_i := signed(ix_flat(hi downto lo));
      iy_i := signed(iy_flat(hi downto lo));
      it_i := signed(it_flat(hi downto lo));

      sxx := sxx + resize(ix_i * ix_i, OUT_BITS);
      syy := syy + resize(iy_i * iy_i, OUT_BITS);
      sxy := sxy + resize(ix_i * iy_i, OUT_BITS);
      sxt := sxt + resize(ix_i * it_i, OUT_BITS);
      syt := syt + resize(iy_i * it_i, OUT_BITS);
    end loop;

    det_i := resize(sxx * syy, OUT_BITS) - resize(sxy * sxy, OUT_BITS);
    u_i := resize(sxy * syt, OUT_BITS) - resize(syy * sxt, OUT_BITS);
    v_i := resize(sxy * sxt, OUT_BITS) - resize(sxx * syt, OUT_BITS);

    det <= det_i;
    u_num <= u_i;
    v_num <= v_i;

    if det_i > to_signed(256, OUT_BITS) then
      valid_solution <= '1';
    else
      valid_solution <= '0';
    end if;
  end process;
end architecture;
