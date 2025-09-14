package fmt_pkg;

	class fmt_trans;
	
	endclass : fmt_trans

	class fmt_formater;
		
		mailbox#(fmt_trans) fmt_mailbox_rec;
		
	endclass : fmt_formater


	class fmt_receiver;
		
		virtual fmt_intf fmt_intf;
		mailbox#(fmt_trans) fmt_mailbox_rec;	
		
		function new();
		
		endfunction
		
		function set_interface(virtual fmt_intf fmt_intf);
			this.fmt_intf = fmt_intf;		
		endfunction
		
		task run();
		
		endtask
		
	endclass : fmt_receiver


	class fmt_agent;
		
		fmt_formater formater;
		fmt_receiver receiver;
		
		function new();
			
		endfunction
		
		function set_interface(virtual fmt_intf fmt_intf);
		
		endfunction
		
	endclass : fmt_agent
	
endpackage
