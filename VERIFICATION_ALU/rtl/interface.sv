


interface alu_if();

	logic [3:0] a;
	logic [3:0] b;
	logic [2:0] op;
	logic [3:0] result;

	modport WR_DRV_MP (output a,b,op);
	modport WR_MON_MP (input a,b,op);
	modport RD_MON_MP (input result);

endinterface
