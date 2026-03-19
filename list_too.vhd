LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY list_too IS
	PORT(
		in1, in2: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
		selection: IN STD_LOGIC;
		vector_out: OUT STD_LOGIC_VECTOR (3 DOWNTO 0);
		default_out: OUT STD_LOGIC;
		ERROR_STREAM: OUT STD_LOGIC
	);
END list_too;

ARCHITECTURE list_too_arch OF list_too IS
	-- about `tparity`: it should be an "out",
	-- but since i can't read from an out i need it as a SIGNAL
	SIGNAL t1, t2, t3, t4, t5, t6, tparity: STD_LOGIC;

	COMPONENT mux2x1 IS
		PORT(
			in1, in2, sel: IN STD_LOGIC;
			out1: OUT STD_LOGIC
		);
	END COMPONENT;
	
	COMPONENT or_port IS
		PORT(
			in1, in2: IN STD_LOGIC;
			out1: OUT STD_LOGIC
		);
	END COMPONENT;
	
	COMPONENT xor_port IS
		PORT(
			in1, in2: IN STD_LOGIC;
			out1: OUT STD_LOGIC
		);
	END COMPONENT;
	
	COMPONENT not_port IS
		PORT(
			in1: IN STD_LOGIC;
			out1: OUT STD_LOGIC
		);
	END COMPONENT;
BEGIN
	-- start of EX1
	
	-- i won't post the "operation order" here 'cause its the effin'
	-- twelfth time that i've worked in this POS
	--mu1: mux2x1 PORT MAP (in1(0), in2(0), selection, vector_out(0));
	--mu2: mux2x1 PORT MAP (in1(1), in2(1), selection, vector_out(1));
	--mu3: mux2x1 PORT MAP (in1(2), in2(2), selection, vector_out(2));
	--mu4: mux2x1 PORT MAP (in1(3), in2(3), selection, vector_out(3));
	
	-- end of EX1
	
	-- start of EX2
	-- i won't post the "operation order" here 'cause its the effin'
	-- twelfth time that i've worked in this POS, again
	--or1: or_port PORT MAP (in1(0), in1(1), t1);
	--or2: or_port PORT MAP (in1(2), in1(3), t2);
	--or3: or_port PORT MAP (t1, t2, t3);
	--not1: not_port PORT MAP (t3, default_out);
	
	-- end of EX2
	
	-- start of EX3
	-- xor(xor(in1(0), in1(1)),  xor(in1(2), in1(3)))
	--xor1: xor_port PORT MAP (in1(0), in2(1), t1);
	--xor2: xor_port PORT MAP (in1(2), in1(3), t2);
	--xor3: xor_port PORT MAP (t1, t2, tparity);

	-- end of EX3
	
	-- start of EX4 (depends on EX3)
	-- xor(xor(xor(in1(0), in1(1)), xor(in1(2), in1(3)), tparity)
	
	--xor4: xor_port PORT MAP (in1(0), in1(1), t4);
	--xor5: xor_port PORT MAP (in1(2), in1(3), t5);
	--xor6: xor_port PORT MAP (t4, t5, t6);
	--xor7: xor_port PORT MAP (t6, tparity, ERROR_STREAM);
	
	-- end of EX4
	
END list_too_arch;