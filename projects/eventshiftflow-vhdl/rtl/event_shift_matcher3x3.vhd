library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity event_shift_matcher3x3 is
  port (
    curr_mask  : in  std_logic_vector(8 downto 0);
    prev_mask  : in  std_logic_vector(8 downto 0);
    vx         : out signed(1 downto 0);
    vy         : out signed(1 downto 0);
    confidence : out unsigned(3 downto 0)
  );
end entity;

architecture comb of event_shift_matcher3x3 is
  type int_vec is array (natural range <>) of integer;
  constant DX : int_vec(0 to 8) := (0, 1, -1, 0, 0, 1, 1, -1, -1);
  constant DY : int_vec(0 to 8) := (0, 0, 0, 1, -1, 1, -1, 1, -1);
begin
  process(all)
    variable best_score : natural;
    variable best_dir   : natural;
    variable score      : natural;
    variable px         : integer;
    variable py         : integer;
    variable prev_index : natural;
    variable curr_index : natural;
  begin
    best_score := 0;
    best_dir := 0;

    for d in 0 to 8 loop
      score := 0;
      for y in 0 to 2 loop
        for x in 0 to 2 loop
          px := x - DX(d);
          py := y - DY(d);
          if px >= 0 and px <= 2 and py >= 0 and py <= 2 then
            curr_index := y * 3 + x;
            prev_index := py * 3 + px;
            if curr_mask(curr_index) = '1' and prev_mask(prev_index) = '1' then
              score := score + 1;
            end if;
          end if;
        end loop;
      end loop;

      if score > best_score then
        best_score := score;
        best_dir := d;
      end if;
    end loop;

    vx <= to_signed(DX(best_dir), 2);
    vy <= to_signed(DY(best_dir), 2);
    confidence <= to_unsigned(best_score, 4);
  end process;
end architecture;

