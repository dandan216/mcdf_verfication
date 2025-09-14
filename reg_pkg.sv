package  reg_pkg;
	
	class reg_trans;
		
	endclass : reg_trans
	
	class reg_generator;
		
		mailbox#(reg_trans) reg_trans_mailbox;
		
	endclass
	
	class reg_driver;
		
		mailbox#(reg_trans) reg_trans_mailbox;		
		virtual reg_intf reg_intf;
		
		function new();
		
		endfunction
		
		function set_interface(virtual reg_intf reg_intf);
			this.reg_intf = reg_intf;
		endfunction
		
		task run();
		
		endtask
		
	endclass : reg_driver
	
	
	class reg_monitor;
		
		virtual reg_intf reg_intf;
		
		function new();
		
		endfunction
		
		function set_interface(virtual reg_intf reg_intf);
			this.reg_intf = reg_intf;
		endfunction
		
		task run();
		
		endtask		
	
	endclass : reg_monitor
	
	
	class reg_agent;
		
		reg_driver driver;
		reg_monitor monitor;
		
		function new();
		
		endfunction
		
		function set_interface(virtual reg_intf reg_intf);
			this.driver.set_interface(reg_intf);
			this.monitor.set_interface(reg_intf);
		endfunction
		
		task run();
		
		endtask			
		
		
	endclass : reg_agent

endpackage 
