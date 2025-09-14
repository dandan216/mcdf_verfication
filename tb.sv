`timescale 1ns/1ps

`include "param_def.v"

interface chnl_intf;
	
	logic[31:0] chnl_data;
	logic chnl_valid;
	logic chnl_ready;
	
endinterface


interface reg_intf;
	
	logic cmd;
	logic[`ADDR_WIDTH:0] cmd_addr;
	logic[`CMD_DATA_WIDTH:0] cmd_data_in;
	logic[`CMD_DATA_WIDTH:0] cmd_data_out;
	
endinterface


interface fmt_intf;
	
	logic fmt_end;
	logic[31:0] fmt_data;
	logic fmt_start;
	logic fmt_grant;
	logic fmt_req;
	logic[5:0] fmt_length;
	logic[1:0]  fmt_chid;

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
		.cmd_data_i  (reg_intf.cmd_data_in),
		.cmd_data_o  (reg_intf.cmd_data_out),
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


endmodule 