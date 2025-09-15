`timescale 1ns/1ps

`include "param_def.v"


interface chnl_intf(input clk);
	
	logic[31:0] chnl_data;
	logic chnl_valid;
	logic chnl_ready;
	
	clocking drv_clk @ (posedge clk);
		
    	default input #1ns output #1ns;
		output chnl_data, chnl_valid;
		input chnl_ready;
		
	endclocking
	
	clocking mon_clk @ (posedge clk);
		
		default input #1ns output #1ns;
		input chnl_data, chnl_ready, chnl_valid;
		
	endclocking
	
endinterface


interface reg_intf(input clk);
	
	logic cmd;
	logic[`ADDR_WIDTH:0] cmd_addr;
	logic[`CMD_DATA_WIDTH:0] cmd_data_s2m;
	logic[`CMD_DATA_WIDTH:0] cmd_data_m2s;
	
	clocking drv_clk @ (posedge clk);
		
		default input #1ns output #1ns;
		input cmd_data_m2s;
		output cmd, cmd_addr, cmd_data_s2m;
		
	endclocking
	
	clocking mon_clk @ (posedge clk);
		
		default input #1ns output #1ns;
		input cmd_data_m2s, cmd, cmd_addr, cmd_data_s2m;

	endclocking
	
	
	
endinterface


interface fmt_intf(input clk);
	
	logic fmt_end;
	logic[31:0] fmt_data;
	logic fmt_start;
	logic fmt_grant;
	logic fmt_req;
	logic[5:0] fmt_length;
	logic[1:0]  fmt_chid;
	
	clocking mon_clk @ (posedge clk);
		
		default input #1ns output #1ns;
		input fmt_end, fmt_data, fmt_start, fmt_grant, fmt_req, fmt_length, fmt_chid;

	endclocking
	
	clocking drv_clk @ (posedge clk);
		
		default input #1ns output #1ns;
		input fmt_end, fmt_data, fmt_start, fmt_req, fmt_length, fmt_chid;
		output fmt_grant;

	endclocking
	
	
endinterface 


module tb;
	

	
	logic clk;
	logic rst_n;
	
	// generate clock;
	initial begin
		clk <= 0;
		forever clk <= !clk;
	end
	
	// reset trigger
	initial begin
		#10 rst_n <= 0;
		repeat(10) @(posedge clk);
		rst_n <= 1;
	end	

	mcdf DUT (
		.ch0_data_i  (chnl_intf0.chnl_data),
		.ch0_ready_o (chnl_intf0.chnl_ready),
		.ch0_vld_i   (chnl_intf0.chnl_valid),
		.ch1_data_i  (chnl_intf1.chnl_data),
		.ch1_ready_o (chnl_intf1.chnl_ready),
		.ch1_vld_i   (chnl_intf1.chnl_valid),
		.ch2_data_i  (chnl_intf2.chnl_data),
		.ch2_ready_o (chnl_intf2.chnl_ready),
		.ch2_vld_i   (chnl_intf2.chnl_valid),
		.clk_i       (clk),
		.cmd_addr_i  (reg_intf.cmd_addr),
		.cmd_data_i  (reg_intf.cmd_data_s2m),
		.cmd_data_o  (reg_intf.cmd_data_m2s),
		.cmd_i       (reg_intf.cmd),
		.fmt_chid_o  (fmt_intf.fmt_chid),
		.fmt_data_o  (fmt_intf.fmt_data),
		.fmt_end_o   (fmt_intf.fmt_end),
		.fmt_grant_i (fmt_intf.fmt_grant),
		.fmt_length_o(fmt_intf.fmt_length),
		.fmt_req_o   (fmt_intf.fmt_req),
		.fmt_start_o (fmt_intf.fmt_start),
		.rstn_i      (rst_n)
	);

	chnl_intf chnl_intf0(.*);
	chnl_intf chnl_intf1(.*);	
	chnl_intf chnl_intf2(.*);	
	reg_intf reg_intf(.*);
	fmt_intf fmt_intf(.*);
	

	import mcdf_pkg::*;
	
	mcdf_reg_write_read_test test0;
	mcdf_reg_illegal_access_test test1;
	mcdf_formatter_length_test test2;
	mcdf_formatter_grant_test test3;
	mcdf_channel_disable_test test4;
	mcdf_arbiter_priority_test test5;

	mcdf_root_test test_list[string];
	string name;

	initial begin 
		
		// initialize test_list	
		test_list["mcdf_reg_write_read_test"] = test0;
		test_list["mcdf_reg_illegal_access_test"] = test1;
		test_list["mcdf_formatter_length_test"] = test2;
		test_list["mcdf_formatter_grant_test"] = test3;
		test_list["mcdf_channel_disable_test"] = test4;
		test_list["mcdf_arbiter_priority_test"] = test5;
		foreach(test_list[i]) test_list[i] = new();
		
		if ($value$plusargs("testname=%s", name)) begin
			if (test_list.exists(name)) begin
				test_list[name].set_interface(chnl_intf0, chnl_intf1, chnl_intf2, reg_intf, fmt_intf);
				test_list[name].run();
			end
			else begin
				$fatal($sformatf("[ERRTEST], test name %s is invalid, please specify a valid name!", name));
			end
		end
		else begin
			$display("NO runtime optiont +TESTNAME=xxx is configured, and run default test mcdf_data_consistence_basic_test");
			test_list["mcdf_reg_write_read_test"].set_interface(chnl_intf0, chnl_intf1, chnl_intf2, reg_intf, fmt_intf);
			test_list["mcdf_reg_write_read_test"].run();
    end
		
	end
		
		
		
	
endmodule 