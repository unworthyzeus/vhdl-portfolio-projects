library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity window3x3 is
  generic (
    IMAGE_WIDTH : positive := 640;
    PIXEL_BITS  : positive := 8
  );
  port (
    clk      : in  std_logic;
    rst      : in  std_logic;
    in_valid : in  std_logic;
    in_pixel : in  std_logic_vector(PIXEL_BITS - 1 downto 0);
    out_valid : out std_logic;
    p00 : out std_logic_vector(PIXEL_BITS - 1 downto 0);
    p01 : out std_logic_vector(PIXEL_BITS - 1 downto 0);
    p02 : out std_logic_vector(PIXEL_BITS - 1 downto 0);
    p10 : out std_logic_vector(PIXEL_BITS - 1 downto 0);
    p11 : out std_logic_vector(PIXEL_BITS - 1 downto 0);
    p12 : out std_logic_vector(PIXEL_BITS - 1 downto 0);
    p20 : out std_logic_vector(PIXEL_BITS - 1 downto 0);
    p21 : out std_logic_vector(PIXEL_BITS - 1 downto 0);
    p22 : out std_logic_vector(PIXEL_BITS - 1 downto 0)
  );
end entity;

architecture rtl of window3x3 is
  subtype pixel_t is std_logic_vector(PIXEL_BITS - 1 downto 0);
  type line_t is array (0 to IMAGE_WIDTH - 1) of pixel_t;

  signal line0 : line_t := (others => (others => '0'));
  signal line1 : line_t := (others => (others => '0'));
  signal x_pos : natural range 0 to IMAGE_WIDTH - 1 := 0;
  signal rows_seen : natural range 0 to 2 := 0;

  signal p00_r, p01_r, p02_r : pixel_t := (others => '0');
  signal p10_r, p11_r, p12_r : pixel_t := (others => '0');
  signal p20_r, p21_r, p22_r : pixel_t := (others => '0');
  signal valid_r : std_logic := '0';
begin
  process(clk)
    variable top_pixel : pixel_t;
    variable mid_pixel : pixel_t;
  begin
    if rising_edge(clk) then
      if rst = '1' then
        x_pos <= 0;
        rows_seen <= 0;
        valid_r <= '0';
        p00_r <= (others => '0');
        p01_r <= (others => '0');
        p02_r <= (others => '0');
        p10_r <= (others => '0');
        p11_r <= (others => '0');
        p12_r <= (others => '0');
        p20_r <= (others => '0');
        p21_r <= (others => '0');
        p22_r <= (others => '0');
      elsif in_valid = '1' then
        mid_pixel := line0(x_pos);
        top_pixel := line1(x_pos);

        line1(x_pos) <= line0(x_pos);
        line0(x_pos) <= in_pixel;

        p00_r <= p01_r;
        p01_r <= p02_r;
        p02_r <= top_pixel;

        p10_r <= p11_r;
        p11_r <= p12_r;
        p12_r <= mid_pixel;

        p20_r <= p21_r;
        p21_r <= p22_r;
        p22_r <= in_pixel;

        if rows_seen = 2 and x_pos >= 2 then
          valid_r <= '1';
        else
          valid_r <= '0';
        end if;

        if x_pos = IMAGE_WIDTH - 1 then
          x_pos <= 0;
          if rows_seen < 2 then
            rows_seen <= rows_seen + 1;
          end if;
        else
          x_pos <= x_pos + 1;
        end if;
      else
        valid_r <= '0';
      end if;
    end if;
  end process;

  out_valid <= valid_r;
  p00 <= p00_r;
  p01 <= p01_r;
  p02 <= p02_r;
  p10 <= p10_r;
  p11 <= p11_r;
  p12 <= p12_r;
  p20 <= p20_r;
  p21 <= p21_r;
  p22 <= p22_r;
end architecture;

