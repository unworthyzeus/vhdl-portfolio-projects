library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.vision_math_pkg.all;

entity pst_edge_lite is
  generic (
    THRESHOLD : natural := 48
  );
  port (
    gx : in signed(11 downto 0);
    gy : in signed(11 downto 0);
    center_pixel : in std_logic_vector(7 downto 0);
    edge_score : out std_logic_vector(7 downto 0);
    edge_mask : out std_logic;
    phase_sector : out unsigned(2 downto 0)
  );
end entity;

architecture comb of pst_edge_lite is
begin
  process(all)
    variable ax : integer;
    variable ay : integer;
    variable c  : integer;
    variable score_i : integer;
    variable adaptive_threshold : integer;
  begin
    ax := abs_int(to_integer(gx));
    ay := abs_int(to_integer(gy));
    c := to_integer(unsigned(center_pixel));

    score_i := ax + ay + ((ax * ay) / 128);
    adaptive_threshold := integer(THRESHOLD) + (c / 16);

    edge_score <= clamp_u8(score_i / 2);
    if score_i > adaptive_threshold then
      edge_mask <= '1';
    else
      edge_mask <= '0';
    end if;

    if ax >= ay then
      if to_integer(gx) >= 0 then
        phase_sector <= "000";
      else
        phase_sector <= "100";
      end if;
    else
      if to_integer(gy) >= 0 then
        phase_sector <= "010";
      else
        phase_sector <= "110";
      end if;
    end if;
  end process;
end architecture;

