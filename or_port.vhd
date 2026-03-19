LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY or_port IS
	PORT(
		in1, in2: IN STD_LOGIC;
		out1: OUT STD_LOGIC
	);
END or_port;

ARCHITECTURE or_port_arch OF or_port IS
BEGIN
	out1 <= in1 or in2;
END or_port_arch;