


class read_monitor extends uvm_monitor;

	`uvm_component_utils(read_monitor)

	function new(string name="read_monitor",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	virtual alu_if.RD_MON_MP vif;
	uvm_analysis_port#(trans) rdm2sb;
	trans th;
	
	env_config ch;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db#(env_config)::get(this,"","env_config",ch))
			`uvm_fatal("READ MONITOR","CONFIG FAILED")
			
		rdm2sb=new("rdm2sb",this);
		
	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		foreach(ch.read_cfg[i])
		begin
			this.vif = ch.read_cfg[i].vif;
		end
		
	endfunction
	
	task run_phase(uvm_phase phase);
	
		forever
		begin
			th=trans::type_id::create("th");
			data_from_dut();
			rdm2sb.write(th);
		end
		
	endtask
	
	task data_from_dut();
	
		#5;
		th.result = vif.result;
		
	endtask

endclass
