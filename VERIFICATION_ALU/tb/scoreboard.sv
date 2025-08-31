


class scoreboard extends uvm_scoreboard;

	`uvm_component_utils(scoreboard)
	
	uvm_tlm_analysis_fifo#(trans) wrm2sb;
	uvm_tlm_analysis_fifo#(trans) rdm2sb;
	
	trans wm;
	trans rm;
	trans h;

	covergroup cg;

		option.per_instance=1;

		a : coverpoint h.a 	{
						bins a[] = {[0:15]};
				 	}

		b : coverpoint h.b	{
						bins a[] = {[0:15]};
				 	}

		op : coverpoint h.op 	{
						bins op[] = {[0:7]};
				    	}

	endgroup

	function new(string name="scoreboard",uvm_component parent);
		super.new(name,parent);
		cg=new();
	endfunction	
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		wrm2sb=new("wrm2sb",this);
		rdm2sb=new("rdm2sb",this);
		
	endfunction
	
	task run_phase(uvm_phase phase);
	
		forever
		begin
			wrm2sb.get(wm);
			h=wm;
			cg.sample();
			rdm2sb.get(rm);
			ref_model(wm);
			`uvm_info("SCOREBOARD","DATA FROM REFERENCE MODEL",UVM_NONE)
			wm.print();
			`uvm_info("SCOREBOARD","DATA FROM READ MONITOR",UVM_NONE)
			rm.print();
			task_to_check(wm);
		end
		
	endtask
	
	task ref_model(trans th);
	
	case (th.op)
            3'b000: th.result = th.a + th.b;       
            3'b001: th.result = th.a - th.b;       
            3'b010: th.result = th.a & th.b;       
            3'b011: th.result = th.a | th.b;       
            3'b100: th.result = th.a ^ th.b;       
            3'b101: th.result = ~th.a;          
            3'b110: th.result = th.a + 1;       
            3'b111: th.result = th.a - 1;       
            default: th.result = 4'b0000;
        endcase
		
	endtask
	
	task task_to_check(trans th);
	
		$display("");
		$display(" result from reference model = %b      result from read monitor = %b",th.result,rm.result);
		$display("");
	
		if(th.result == rm.result)
		begin
			$display("#######################################");
			$display("");
			$display("############    SUCCESS    ############");
			$display("");
			$display("#######################################");
		end
		
		else 
		begin
			$display("#######################################");
			$display("");
			$display("############    FAILURE    ############");
			$display("");
			$display("#######################################");
		end
		
	endtask
	
endclass
