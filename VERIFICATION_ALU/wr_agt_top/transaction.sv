


class trans extends uvm_sequence_item;

	`uvm_object_utils(trans)

	function new(string name="trans");
		super.new(name);
	endfunction

	randc logic[3:0] a;
	randc logic[3:0] b;
	randc logic[2:0] op;
	logic[3:0] result;

	function void do_print(uvm_printer printer);
		super.do_print(printer);
		printer.print_field("a",this.a,$bits(a),UVM_BIN);
		printer.print_field("b",this.b,$bits(b),UVM_BIN);
		printer.print_field("op",this.op,$bits(op),UVM_BIN);
		printer.print_field("result",this.result,$bits(result),UVM_BIN);
	endfunction

endclass
