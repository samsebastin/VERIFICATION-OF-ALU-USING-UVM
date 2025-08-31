


module top;

	import uvm_pkg::*;

	import alu_pkg::*;

	alu_if intf();
	
	alu dut(
			.a(intf.a),
			.b(intf.b),
			.op(intf.op),
			.result(intf.result)
		    );
initial
begin

	uvm_config_db#(virtual alu_if)::set(null,"*","alu_if",intf);
	run_test("test");
	
end

endmodule
