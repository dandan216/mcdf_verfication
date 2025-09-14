package mcdf_pkg;
	
	
	class mcdf_root_test;
		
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
