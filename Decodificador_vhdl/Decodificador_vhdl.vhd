library ieee;
use ieee.std_logic_1164.all;

entity Decodificador_vhdl is
	port(
		entrada : in std_logic_vector( 1 downto 0);
		saida : out std_logic_vector( 0 to 3)
	);
end Decodificador_vhdl;

architecture Decodificador_vhdlBehave of Decodificador_vhdl is
begin

saida <=	"1000" when (entrada = "00") else
			"0100" when (entrada = "01") else
			"0010" when (entrada = "10") else
			"0001" when (entrada = "11");
			
end Decodificador_vhdlBehave;