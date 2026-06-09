library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity binary_conv3x3 is
  generic (
    THRESHOLD : natural := 5
  );
  port (
    pixels : in  std_logic_vector(8 downto 0);
    weights : in std_logic_vector(8 downto 0);
    activation : out std_logic;
    match_count : out unsigned(3 downto 0)
  );
end entity;

architecture comb of binary_conv3x3 is
begin
  process(all)
    variable c : natural := 0;
  begin
    c := 0;
    for i in 0 to 8 loop
      if pixels(i) = weights(i) then
        c := c + 1;
      end if;
    end loop;

    match_count <= to_unsigned(c, 4);
    if c >= THRESHOLD then
      activation <= '1';
    else
      activation <= '0';
    end if;
  end process;
end architecture;

