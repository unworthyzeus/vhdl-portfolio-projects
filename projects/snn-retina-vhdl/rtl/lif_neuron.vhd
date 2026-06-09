library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity lif_neuron is
  generic (
    MEM_BITS : positive := 16
  );
  port (
    clk       : in  std_logic;
    rst       : in  std_logic;
    in_valid  : in  std_logic;
    current   : in  signed(MEM_BITS - 1 downto 0);
    leak      : in  signed(MEM_BITS - 1 downto 0);
    threshold : in  signed(MEM_BITS - 1 downto 0);
    spike     : out std_logic;
    membrane  : out signed(MEM_BITS - 1 downto 0)
  );
end entity;

architecture rtl of lif_neuron is
  signal mem_r : signed(MEM_BITS - 1 downto 0) := (others => '0');
  signal spike_r : std_logic := '0';
begin
  process(clk)
    variable next_mem : signed(MEM_BITS - 1 downto 0);
  begin
    if rising_edge(clk) then
      if rst = '1' then
        mem_r <= (others => '0');
        spike_r <= '0';
      elsif in_valid = '1' then
        next_mem := mem_r + current - leak;
        if next_mem >= threshold then
          mem_r <= (others => '0');
          spike_r <= '1';
        else
          mem_r <= next_mem;
          spike_r <= '0';
        end if;
      else
        spike_r <= '0';
      end if;
    end if;
  end process;

  spike <= spike_r;
  membrane <= mem_r;
end architecture;

