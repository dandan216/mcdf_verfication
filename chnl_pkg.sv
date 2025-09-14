
package chnl_pkg;
	
	class chnl_trans;
	
	endclass : chnl_trans
	
	class chnl_generator;
		
		mailbox#(chnl_trans) chnl_trans_mail;
		
	endclass : chnl_generator
	
	
	class chnl_driver;
		
		mailbox#(chnl_trans) chnl_trans_mail;			
		virtual chnl_intf intf;
		
		function new();
		
		endfunction
		
		task run();
		
		endtask
		
		function set_interface(virtual chnl_intf intf);
			this.intf = intf;
		endfunction 
		
	endclass : chnl_driver
	
	class chnl_monitor; 
		
		virtual chnl_intf intf;
		function new();
		
		endfunction
		
		task run();
		
		endtask
		
		function set_interface(virtual chnl_intf intf);
			this.intf = intf;
		endfunction
		
	endclass : chnl_monitor 
	
	class chnl_agent;
		
		chnl_driver driver;
		chnl_monitor monitor;
		virtual chnl_intf intf;
		
		function new();
		
		endfunction
		
		task run();
		
		endtask
		
		function set_interface(virtual chnl_intf intf);
			this.intf = intf;
			this.driver.set_interface(intf);
			this.monitor.set_interface(intf);
		endfunction 
	
	endclass : chnl_agent
	
endpackage