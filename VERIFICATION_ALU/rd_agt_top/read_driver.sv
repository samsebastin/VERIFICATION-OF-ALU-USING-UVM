


class read_driver extends uvm_driver#(trans);

	`uvm_component_utils(read_driver)

	function new(string name="read_driver",uvm_component parent);
		super.new(name,parent);
	endfunction

endclass
