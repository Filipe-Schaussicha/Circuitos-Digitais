entity somador_vhdl is 
		port(
			cin : in bit;
			a0in: in bit;
			a1in: in bit;
			b0in: in bit;
			b1in: in bit;
			
			out1: out bit;
			out2: out bit;
			cout: out bit
		);
end somador_vhdl;

architecture somador_vhdlBehave of somador_vhdl is
begin

out1 <= (cin xor b0in) xor a0in;

out2 <= (((a0in and cin) or (b0in and cin) or (b0in and a0in)) xor a1in) xor b1in;

cout <= (((a0in and cin) or (b0in and cin) or (b0in and a0in))and a1in) xor (((a0in and cin) or (b0in and cin) or (b0in and a0in)) and b1in) xor( b1in and a1in);

end somador_vhdlBehave;