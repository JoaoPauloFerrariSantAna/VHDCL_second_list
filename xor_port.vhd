LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY xor_port IS
	PORT(
		in1, in2: IN STD_LOGIC;
		out1: OUT STD_LOGIC
	);
END xor_port;

ARCHITECTURE xor_port_arch OF xor_port IS
BEGIN
	out1 <= in1 xor in2;
END xor_port_arch;