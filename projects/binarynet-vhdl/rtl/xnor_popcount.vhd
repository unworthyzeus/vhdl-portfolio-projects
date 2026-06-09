library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity xnor_popcount is
  generic (
    N          : positive := 9;
    COUNT_BITS : positive := 4
  );
  port (
    a     : in  std_logic_vector(N - 1 downto 0);
    b     : in  std_logic_vector(N - 1 downto 0);
    count : out unsigned(COUNT_BITS - 1 downto 0)
  );
end entity;

architecture comb of xnor_popcount is
begin
  process(all)
    variable c : natural := 0;
  begin
    c := 0;
    for i in 0 to N - 1 loop
      if a(i) = b(i) then
        c := c + 1;
      end if;
    end loop;
    count <= to_unsigned(c, COUNT_BITS);
  end process;
end architecture;

