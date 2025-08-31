


class write_monitor extends uvm_monitor;

	`uvm_component_utils(write_monitor)

	function new(string name="write_monitor",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	virtual alu_if.WR_MON_MP vif;
	uvm_analysis_port#(trans) wrm2sb;
	trans th;
	
	env_config ch;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db#(env_config)::get(this,"","env_config",ch))
			`uvm_fatal("WRITE MONITOR","CONFIG FAILED")
		
		wrm2sb=new("wrm2sb",this);
		
	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		foreach(ch.write_cfg[i])
		begin
			this.vif = ch.write_cfg[i].vif;
		end
		
	endfunction
	
	task run_phase(uvm_phase phase);
	
		forever
		begin
			th=trans::type_id::create("th");
			data_from_dut();
			wrm2sb.write(th);
		end
		
	endtask
	
	task data_from_dut();
	
		#5;
		th.a = vif.a;
		th.b = vif.b;
		th.op = vif.op;
		
	endtask
	
endclass
