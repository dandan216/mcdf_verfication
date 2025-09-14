package mcdf_pkg;
	
	import chnl_pkg::chnl_agent;
	import reg_pkg::reg_agent;
	import fmt_pkg::fmt_agent;
	
	class mcdf_env;
		
		chnl_agent chnl_agents[3];
		reg_agent reg_agent;
		fmt_agent fmt_agent;
		
		function new();
		
		endfunction 
		
		task run();
		
		endtask
		
		function set_interface(
			virtual chnl_intf chnl0_if, 
			virtual chnl_intf chnl1_if, 
			virtual chnl_intf chnl2_if,
			virtual reg_intf reg_if, 
			virtual fmt_intf fmt_if
			);
			this.chnl_agents[0].set_interface(chnl0_if);	
			this.chnl_agents[1].set_interface(chnl1_if);			
			this.chnl_agents[2].set_interface(chnl2_if);
			this.reg_agent.set_interface(reg_if);
			this.fmt_agent.set_interface(fmt_if);		
		endfunction
		
	endclass : mcdf_env
	
	import chnl_pkg::chnl_generator;
	import reg_pkg::reg_generator;
	
	class mcdf_generator;
		
		chnl_generator chnl_generator[3];
		reg_generator reg_generator;
		
	endclass : mcdf_generator
	
	class mcdf_checker;
		
	endclass : mcdf_checker
	
	class mcdf_root_test;
		
		mcdf_env mcdf_env;
		mcdf_generator mcdf_generator;
		mcdf_checker mcdf_checker;
		
		function connect_mailbox();
			connect_mailbox4chnl();
			connect_mailbox4reg();
			connect_mailbox4fmt();
		endfunction
		
		function connect_mailbox4chnl();			
			foreach(this.mcdf_generator.chnl_generator[i]) begin
				this.mcdf_generator.chnl_generator[i].chnl_trans_mail = new(1);
				this.mcdf_env.chnl_agents[i].driver.chnl_trans_mail = this.mcdf_generator.chnl_generator[i].chnl_trans_mail;
			end			
		endfunction	
		
		function connect_mailbox4reg();
			this.mcdf_generator.reg_generator.reg_trans_mailbox = new(1);
			this.mcdf_env.reg_agent.driver.reg_trans_mailbox = this.mcdf_generator.reg_generator.reg_trans_mailbox;
		endfunction 
		
		function connect_mailbox4fmt();
			
		endfunction
		
		function new();
			
		endfunction
		
		
		function run();
		
		endfunction 
		
		
		function set_interface(
			virtual chnl_intf chnl0_if, 
			virtual chnl_intf chnl1_if, 
			virtual chnl_intf chnl2_if, 
			virtual reg_intf reg_if, 
			virtual fmt_intf fmt_if
			);
		this.mcdf_env.set_interface(chnl0_if,chnl1_if,chnl2_if,reg_if,fmt_if);
			
		endfunction 
		
	endclass : mcdf_root_test


	class mcdf_reg_write_read_test extends mcdf_root_test;
		
	endclass : mcdf_reg_write_read_test


	class mcdf_reg_illegal_access_test extends mcdf_root_test;
		
	endclass : mcdf_reg_illegal_access_test
	
	
	class mcdf_channel_disable_test extends mcdf_root_test;
		
	endclass : mcdf_channel_disable_test
	
	
	class mcdf_arbiter_priority_test extends mcdf_root_test;
		
	endclass : mcdf_arbiter_priority_test
	
	
	class mcdf_formatter_length_test extends mcdf_root_test;
		
	endclass : mcdf_formatter_length_test
	
	
	class mcdf_formatter_grant_test extends mcdf_root_test;
		
	endclass : mcdf_formatter_grant_test


endpackage
