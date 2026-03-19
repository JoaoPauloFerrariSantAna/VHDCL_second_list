LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY mux2x1 IS
PORT(
	in1, in2, sel: IN STD_LOGIC;
	out1: OUT STD_LOGIC
);
END mux2x1 ;

ARCHITECTURE arch_mux OF mux2x1 IS
BEGIN
	PROCESS(in1, in2, sel)
	BEGIN
		if sel ='0' then
			out1 <= in1;
		else
			out1 <= in2;
		end if;
	END PROCESS;
END arch_mux;