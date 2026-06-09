library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity lk3x3_solver is
  generic (
    GRAD_BITS : positive := 10;
    OUT_BITS  : positive := 32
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
    variable sxx : integer;
    variable syy : integer;
    variable sxy : integer;
    variable sxt : integer;
    variable syt : integer;
    variable ix_i : integer;
    variable iy_i : integer;
    variable it_i : integer;
    variable lo : natural;
    variable hi : natural;
    variable det_i : integer;
    variable u_i : integer;
    variable v_i : integer;
  begin
    sxx := 0;
    syy := 0;
    sxy := 0;
    sxt := 0;
    syt := 0;

    for i in 0 to 8 loop
      lo := i * GRAD_BITS;
      hi := lo + GRAD_BITS - 1;
      ix_i := to_integer(signed(ix_flat(hi downto lo)));
      iy_i := to_integer(signed(iy_flat(hi downto lo)));
      it_i := to_integer(signed(it_flat(hi downto lo)));

      sxx := sxx + (ix_i * ix_i);
      syy := syy + (iy_i * iy_i);
      sxy := sxy + (ix_i * iy_i);
      sxt := sxt + (ix_i * it_i);
      syt := syt + (iy_i * it_i);
    end loop;

    det_i := (sxx * syy) - (sxy * sxy);
    u_i := (sxy * syt) - (syy * sxt);
    v_i := (sxy * sxt) - (sxx * syt);

    det <= to_signed(det_i, OUT_BITS);
    u_num <= to_signed(u_i, OUT_BITS);
    v_num <= to_signed(v_i, OUT_BITS);

    if det_i > 256 then
      valid_solution <= '1';
    else
      valid_solution <= '0';
    end if;
  end process;
end architecture;

