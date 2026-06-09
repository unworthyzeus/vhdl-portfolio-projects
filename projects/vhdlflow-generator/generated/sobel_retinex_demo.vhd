library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.vision_math_pkg.all;

entity sobel_retinex_demo is
  generic (
    IMAGE_WIDTH : positive := 640
  );
  port (
    clk       : in  std_logic;
    rst       : in  std_logic;
    in_valid  : in  std_logic;
    in_pixel  : in  std_logic_vector(7 downto 0);
    out_valid : out std_logic;
    out_pixel : out std_logic_vector(7 downto 0)
  );
end entity;

architecture rtl of sobel_retinex_demo is
  signal win_valid : std_logic;
  signal win_p00 : std_logic_vector(7 downto 0);
  signal win_p01 : std_logic_vector(7 downto 0);
  signal win_p02 : std_logic_vector(7 downto 0);
  signal win_p10 : std_logic_vector(7 downto 0);
  signal win_p11 : std_logic_vector(7 downto 0);
  signal win_p12 : std_logic_vector(7 downto 0);
  signal win_p20 : std_logic_vector(7 downto 0);
  signal win_p21 : std_logic_vector(7 downto 0);
  signal win_p22 : std_logic_vector(7 downto 0);
  signal sobel_gx : signed(11 downto 0);
  signal sobel_gy : signed(11 downto 0);
  signal sobel_mag : std_logic_vector(7 downto 0);
  signal retinex_pixel : std_logic_vector(7 downto 0);
begin

  win_u : entity work.window3x3
    generic map (
      IMAGE_WIDTH => IMAGE_WIDTH,
      PIXEL_BITS => 8
    )
    port map (
      clk => clk,
      rst => rst,
      in_valid => in_valid,
      in_pixel => in_pixel,
      out_valid => win_valid,
      p00 => win_p00,
      p01 => win_p01,
      p02 => win_p02,
      p10 => win_p10,
      p11 => win_p11,
      p12 => win_p12,
      p20 => win_p20,
      p21 => win_p21,
      p22 => win_p22
    );

  sobel_u : entity work.sobel3x3
    port map (
      p00 => win_p00,
      p01 => win_p01,
      p02 => win_p02,
      p10 => win_p10,
      p11 => win_p11,
      p12 => win_p12,
      p20 => win_p20,
      p21 => win_p21,
      p22 => win_p22,
      gx => sobel_gx,
      gy => sobel_gy,
      mag => sobel_mag
    );

  retinex_u : entity work.retinex_lite3x3
    generic map (
      DETAIL_GAIN => 2,
      BLACK_LIFT => 4
    )
    port map (
      p00 => win_p00,
      p01 => win_p01,
      p02 => win_p02,
      p10 => win_p10,
      p11 => win_p11,
      p12 => win_p12,
      p20 => win_p20,
      p21 => win_p21,
      p22 => win_p22,
      y => retinex_pixel
    );

  out_valid <= win_valid;
  out_pixel <= retinex_pixel;
end architecture;
