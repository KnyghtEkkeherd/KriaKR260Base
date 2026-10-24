-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- -------------------------------------------------------------------------------
-- This file contains confidential and proprietary information
-- of AMD and is protected under U.S. and international copyright
-- and other intellectual property laws.
--
-- DISCLAIMER
-- This disclaimer is not a license and does not grant any
-- rights to the materials distributed herewith. Except as
-- otherwise provided in a valid license issued to you by
-- AMD, and to the maximum extent permitted by applicable
-- law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
-- WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
-- AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
-- BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
-- INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
-- (2) AMD shall not be liable (whether in contract or tort,
-- including negligence, or under any other theory of
-- liability) for any loss or damage of any kind or nature
-- related to, arising under or in connection with these
-- materials, including for any direct, or any indirect,
-- special, incidental, or consequential loss or damage
-- (including loss of data, profits, goodwill, or any type of
-- loss or damage suffered as a result of any action brought
-- by a third party) even if such damage or loss was
-- reasonably foreseeable or AMD had been advised of the
-- possibility of the same.
--
-- CRITICAL APPLICATIONS
-- AMD products are not designed or intended to be fail-
-- safe, or for use in any application requiring fail-safe
-- performance, such as life-support or safety devices or
-- systems, Class III medical devices, nuclear facilities,
-- applications related to the deployment of airbags, or any
-- other applications that could lead to death, personal
-- injury, or severe property or environmental damage
-- (individually and collectively, "Critical
-- Applications"). Customer assumes the sole risk and
-- liability of any use of AMD products in Critical
-- Applications, subject only to applicable laws and
-- regulations governing limitations on product liability.
--
-- THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
-- PART OF THIS FILE AT ALL TIMES.
--
-- DO NOT MODIFY THIS FILE.

-- MODULE VLNV: amd.com:blockdesign:bd_0:1.0

-- The following code must appear in the VHDL architecture header.

-- COMP_TAG     ------ Begin cut for COMPONENT Declaration ------
COMPONENT bd_0
  PORT (
    ap_clk : IN STD_LOGIC;
    ap_rst_n : IN STD_LOGIC;
    event_done : OUT STD_LOGIC;
    event_start : OUT STD_LOGIC;
    interrupt : OUT STD_LOGIC;
    stall_done_ext : OUT STD_LOGIC;
    stall_done_int : OUT STD_LOGIC;
    stall_done_str : OUT STD_LOGIC;
    stall_start_ext : OUT STD_LOGIC;
    stall_start_int : OUT STD_LOGIC;
    stall_start_str : OUT STD_LOGIC;
    m_axi_gmem0_araddr : OUT STD_LOGIC_VECTOR(63 DOWNTO 0);
    m_axi_gmem0_arburst : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem0_arcache : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem0_arid : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem0_arlen : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    m_axi_gmem0_arlock : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem0_arprot : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_gmem0_arqos : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem0_arready : IN STD_LOGIC;
    m_axi_gmem0_arregion : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem0_arsize : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_gmem0_arvalid : OUT STD_LOGIC;
    m_axi_gmem0_awaddr : OUT STD_LOGIC_VECTOR(63 DOWNTO 0);
    m_axi_gmem0_awburst : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem0_awcache : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem0_awid : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem0_awlen : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    m_axi_gmem0_awlock : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem0_awprot : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_gmem0_awqos : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem0_awready : IN STD_LOGIC;
    m_axi_gmem0_awregion : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem0_awsize : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_gmem0_awvalid : OUT STD_LOGIC;
    m_axi_gmem0_bid : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem0_bready : OUT STD_LOGIC;
    m_axi_gmem0_bresp : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem0_bvalid : IN STD_LOGIC;
    m_axi_gmem0_rdata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    m_axi_gmem0_rid : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem0_rlast : IN STD_LOGIC;
    m_axi_gmem0_rready : OUT STD_LOGIC;
    m_axi_gmem0_rresp : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem0_rvalid : IN STD_LOGIC;
    m_axi_gmem0_wdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    m_axi_gmem0_wid : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem0_wlast : OUT STD_LOGIC;
    m_axi_gmem0_wready : IN STD_LOGIC;
    m_axi_gmem0_wstrb : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem0_wvalid : OUT STD_LOGIC;
    m_axi_gmem1_araddr : OUT STD_LOGIC_VECTOR(63 DOWNTO 0);
    m_axi_gmem1_arburst : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem1_arcache : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem1_arid : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem1_arlen : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    m_axi_gmem1_arlock : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem1_arprot : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_gmem1_arqos : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem1_arready : IN STD_LOGIC;
    m_axi_gmem1_arregion : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem1_arsize : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_gmem1_arvalid : OUT STD_LOGIC;
    m_axi_gmem1_awaddr : OUT STD_LOGIC_VECTOR(63 DOWNTO 0);
    m_axi_gmem1_awburst : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem1_awcache : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem1_awid : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem1_awlen : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    m_axi_gmem1_awlock : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem1_awprot : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_gmem1_awqos : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem1_awready : IN STD_LOGIC;
    m_axi_gmem1_awregion : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem1_awsize : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_gmem1_awvalid : OUT STD_LOGIC;
    m_axi_gmem1_bid : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem1_bready : OUT STD_LOGIC;
    m_axi_gmem1_bresp : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem1_bvalid : IN STD_LOGIC;
    m_axi_gmem1_rdata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    m_axi_gmem1_rid : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem1_rlast : IN STD_LOGIC;
    m_axi_gmem1_rready : OUT STD_LOGIC;
    m_axi_gmem1_rresp : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem1_rvalid : IN STD_LOGIC;
    m_axi_gmem1_wdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    m_axi_gmem1_wid : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem1_wlast : OUT STD_LOGIC;
    m_axi_gmem1_wready : IN STD_LOGIC;
    m_axi_gmem1_wstrb : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem1_wvalid : OUT STD_LOGIC;
    m_axi_gmem2_araddr : OUT STD_LOGIC_VECTOR(63 DOWNTO 0);
    m_axi_gmem2_arburst : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem2_arcache : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem2_arid : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem2_arlen : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    m_axi_gmem2_arlock : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem2_arprot : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_gmem2_arqos : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem2_arready : IN STD_LOGIC;
    m_axi_gmem2_arregion : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem2_arsize : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_gmem2_arvalid : OUT STD_LOGIC;
    m_axi_gmem2_awaddr : OUT STD_LOGIC_VECTOR(63 DOWNTO 0);
    m_axi_gmem2_awburst : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem2_awcache : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem2_awid : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem2_awlen : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    m_axi_gmem2_awlock : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem2_awprot : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_gmem2_awqos : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem2_awready : IN STD_LOGIC;
    m_axi_gmem2_awregion : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem2_awsize : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_gmem2_awvalid : OUT STD_LOGIC;
    m_axi_gmem2_bid : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem2_bready : OUT STD_LOGIC;
    m_axi_gmem2_bresp : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem2_bvalid : IN STD_LOGIC;
    m_axi_gmem2_rdata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    m_axi_gmem2_rid : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem2_rlast : IN STD_LOGIC;
    m_axi_gmem2_rready : OUT STD_LOGIC;
    m_axi_gmem2_rresp : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem2_rvalid : IN STD_LOGIC;
    m_axi_gmem2_wdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    m_axi_gmem2_wid : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem2_wlast : OUT STD_LOGIC;
    m_axi_gmem2_wready : IN STD_LOGIC;
    m_axi_gmem2_wstrb : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem2_wvalid : OUT STD_LOGIC;
    m_axi_gmem3_araddr : OUT STD_LOGIC_VECTOR(63 DOWNTO 0);
    m_axi_gmem3_arburst : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem3_arcache : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem3_arid : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem3_arlen : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    m_axi_gmem3_arlock : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem3_arprot : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_gmem3_arqos : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem3_arready : IN STD_LOGIC;
    m_axi_gmem3_arregion : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem3_arsize : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_gmem3_arvalid : OUT STD_LOGIC;
    m_axi_gmem3_awaddr : OUT STD_LOGIC_VECTOR(63 DOWNTO 0);
    m_axi_gmem3_awburst : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem3_awcache : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem3_awid : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem3_awlen : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    m_axi_gmem3_awlock : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem3_awprot : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_gmem3_awqos : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem3_awready : IN STD_LOGIC;
    m_axi_gmem3_awregion : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem3_awsize : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    m_axi_gmem3_awvalid : OUT STD_LOGIC;
    m_axi_gmem3_bid : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem3_bready : OUT STD_LOGIC;
    m_axi_gmem3_bresp : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem3_bvalid : IN STD_LOGIC;
    m_axi_gmem3_rdata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    m_axi_gmem3_rid : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem3_rlast : IN STD_LOGIC;
    m_axi_gmem3_rready : OUT STD_LOGIC;
    m_axi_gmem3_rresp : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    m_axi_gmem3_rvalid : IN STD_LOGIC;
    m_axi_gmem3_wdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    m_axi_gmem3_wid : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    m_axi_gmem3_wlast : OUT STD_LOGIC;
    m_axi_gmem3_wready : IN STD_LOGIC;
    m_axi_gmem3_wstrb : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    m_axi_gmem3_wvalid : OUT STD_LOGIC;
    s_axi_control_araddr : IN STD_LOGIC_VECTOR(6 DOWNTO 0);
    s_axi_control_arready : OUT STD_LOGIC;
    s_axi_control_arvalid : IN STD_LOGIC;
    s_axi_control_awaddr : IN STD_LOGIC_VECTOR(6 DOWNTO 0);
    s_axi_control_awready : OUT STD_LOGIC;
    s_axi_control_awvalid : IN STD_LOGIC;
    s_axi_control_bready : IN STD_LOGIC;
    s_axi_control_bresp : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    s_axi_control_bvalid : OUT STD_LOGIC;
    s_axi_control_rdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    s_axi_control_rready : IN STD_LOGIC;
    s_axi_control_rresp : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    s_axi_control_rvalid : OUT STD_LOGIC;
    s_axi_control_wdata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    s_axi_control_wready : OUT STD_LOGIC;
    s_axi_control_wstrb : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    s_axi_control_wvalid : IN STD_LOGIC
  );
END COMPONENT;
-- COMP_TAG_END ------  End cut for COMPONENT Declaration  ------

-- The following code must appear in the VHDL architecture
-- body. Substitute your own instance name and net names.

-- INST_TAG     ------ Begin cut for INSTANTIATION Template ------
your_instance_name : bd_0
  PORT MAP (
    ap_clk => ap_clk,
    ap_rst_n => ap_rst_n,
    event_done => event_done,
    event_start => event_start,
    interrupt => interrupt,
    stall_done_ext => stall_done_ext,
    stall_done_int => stall_done_int,
    stall_done_str => stall_done_str,
    stall_start_ext => stall_start_ext,
    stall_start_int => stall_start_int,
    stall_start_str => stall_start_str,
    m_axi_gmem0_araddr => m_axi_gmem0_araddr,
    m_axi_gmem0_arburst => m_axi_gmem0_arburst,
    m_axi_gmem0_arcache => m_axi_gmem0_arcache,
    m_axi_gmem0_arid => m_axi_gmem0_arid,
    m_axi_gmem0_arlen => m_axi_gmem0_arlen,
    m_axi_gmem0_arlock => m_axi_gmem0_arlock,
    m_axi_gmem0_arprot => m_axi_gmem0_arprot,
    m_axi_gmem0_arqos => m_axi_gmem0_arqos,
    m_axi_gmem0_arready => m_axi_gmem0_arready,
    m_axi_gmem0_arregion => m_axi_gmem0_arregion,
    m_axi_gmem0_arsize => m_axi_gmem0_arsize,
    m_axi_gmem0_arvalid => m_axi_gmem0_arvalid,
    m_axi_gmem0_awaddr => m_axi_gmem0_awaddr,
    m_axi_gmem0_awburst => m_axi_gmem0_awburst,
    m_axi_gmem0_awcache => m_axi_gmem0_awcache,
    m_axi_gmem0_awid => m_axi_gmem0_awid,
    m_axi_gmem0_awlen => m_axi_gmem0_awlen,
    m_axi_gmem0_awlock => m_axi_gmem0_awlock,
    m_axi_gmem0_awprot => m_axi_gmem0_awprot,
    m_axi_gmem0_awqos => m_axi_gmem0_awqos,
    m_axi_gmem0_awready => m_axi_gmem0_awready,
    m_axi_gmem0_awregion => m_axi_gmem0_awregion,
    m_axi_gmem0_awsize => m_axi_gmem0_awsize,
    m_axi_gmem0_awvalid => m_axi_gmem0_awvalid,
    m_axi_gmem0_bid => m_axi_gmem0_bid,
    m_axi_gmem0_bready => m_axi_gmem0_bready,
    m_axi_gmem0_bresp => m_axi_gmem0_bresp,
    m_axi_gmem0_bvalid => m_axi_gmem0_bvalid,
    m_axi_gmem0_rdata => m_axi_gmem0_rdata,
    m_axi_gmem0_rid => m_axi_gmem0_rid,
    m_axi_gmem0_rlast => m_axi_gmem0_rlast,
    m_axi_gmem0_rready => m_axi_gmem0_rready,
    m_axi_gmem0_rresp => m_axi_gmem0_rresp,
    m_axi_gmem0_rvalid => m_axi_gmem0_rvalid,
    m_axi_gmem0_wdata => m_axi_gmem0_wdata,
    m_axi_gmem0_wid => m_axi_gmem0_wid,
    m_axi_gmem0_wlast => m_axi_gmem0_wlast,
    m_axi_gmem0_wready => m_axi_gmem0_wready,
    m_axi_gmem0_wstrb => m_axi_gmem0_wstrb,
    m_axi_gmem0_wvalid => m_axi_gmem0_wvalid,
    m_axi_gmem1_araddr => m_axi_gmem1_araddr,
    m_axi_gmem1_arburst => m_axi_gmem1_arburst,
    m_axi_gmem1_arcache => m_axi_gmem1_arcache,
    m_axi_gmem1_arid => m_axi_gmem1_arid,
    m_axi_gmem1_arlen => m_axi_gmem1_arlen,
    m_axi_gmem1_arlock => m_axi_gmem1_arlock,
    m_axi_gmem1_arprot => m_axi_gmem1_arprot,
    m_axi_gmem1_arqos => m_axi_gmem1_arqos,
    m_axi_gmem1_arready => m_axi_gmem1_arready,
    m_axi_gmem1_arregion => m_axi_gmem1_arregion,
    m_axi_gmem1_arsize => m_axi_gmem1_arsize,
    m_axi_gmem1_arvalid => m_axi_gmem1_arvalid,
    m_axi_gmem1_awaddr => m_axi_gmem1_awaddr,
    m_axi_gmem1_awburst => m_axi_gmem1_awburst,
    m_axi_gmem1_awcache => m_axi_gmem1_awcache,
    m_axi_gmem1_awid => m_axi_gmem1_awid,
    m_axi_gmem1_awlen => m_axi_gmem1_awlen,
    m_axi_gmem1_awlock => m_axi_gmem1_awlock,
    m_axi_gmem1_awprot => m_axi_gmem1_awprot,
    m_axi_gmem1_awqos => m_axi_gmem1_awqos,
    m_axi_gmem1_awready => m_axi_gmem1_awready,
    m_axi_gmem1_awregion => m_axi_gmem1_awregion,
    m_axi_gmem1_awsize => m_axi_gmem1_awsize,
    m_axi_gmem1_awvalid => m_axi_gmem1_awvalid,
    m_axi_gmem1_bid => m_axi_gmem1_bid,
    m_axi_gmem1_bready => m_axi_gmem1_bready,
    m_axi_gmem1_bresp => m_axi_gmem1_bresp,
    m_axi_gmem1_bvalid => m_axi_gmem1_bvalid,
    m_axi_gmem1_rdata => m_axi_gmem1_rdata,
    m_axi_gmem1_rid => m_axi_gmem1_rid,
    m_axi_gmem1_rlast => m_axi_gmem1_rlast,
    m_axi_gmem1_rready => m_axi_gmem1_rready,
    m_axi_gmem1_rresp => m_axi_gmem1_rresp,
    m_axi_gmem1_rvalid => m_axi_gmem1_rvalid,
    m_axi_gmem1_wdata => m_axi_gmem1_wdata,
    m_axi_gmem1_wid => m_axi_gmem1_wid,
    m_axi_gmem1_wlast => m_axi_gmem1_wlast,
    m_axi_gmem1_wready => m_axi_gmem1_wready,
    m_axi_gmem1_wstrb => m_axi_gmem1_wstrb,
    m_axi_gmem1_wvalid => m_axi_gmem1_wvalid,
    m_axi_gmem2_araddr => m_axi_gmem2_araddr,
    m_axi_gmem2_arburst => m_axi_gmem2_arburst,
    m_axi_gmem2_arcache => m_axi_gmem2_arcache,
    m_axi_gmem2_arid => m_axi_gmem2_arid,
    m_axi_gmem2_arlen => m_axi_gmem2_arlen,
    m_axi_gmem2_arlock => m_axi_gmem2_arlock,
    m_axi_gmem2_arprot => m_axi_gmem2_arprot,
    m_axi_gmem2_arqos => m_axi_gmem2_arqos,
    m_axi_gmem2_arready => m_axi_gmem2_arready,
    m_axi_gmem2_arregion => m_axi_gmem2_arregion,
    m_axi_gmem2_arsize => m_axi_gmem2_arsize,
    m_axi_gmem2_arvalid => m_axi_gmem2_arvalid,
    m_axi_gmem2_awaddr => m_axi_gmem2_awaddr,
    m_axi_gmem2_awburst => m_axi_gmem2_awburst,
    m_axi_gmem2_awcache => m_axi_gmem2_awcache,
    m_axi_gmem2_awid => m_axi_gmem2_awid,
    m_axi_gmem2_awlen => m_axi_gmem2_awlen,
    m_axi_gmem2_awlock => m_axi_gmem2_awlock,
    m_axi_gmem2_awprot => m_axi_gmem2_awprot,
    m_axi_gmem2_awqos => m_axi_gmem2_awqos,
    m_axi_gmem2_awready => m_axi_gmem2_awready,
    m_axi_gmem2_awregion => m_axi_gmem2_awregion,
    m_axi_gmem2_awsize => m_axi_gmem2_awsize,
    m_axi_gmem2_awvalid => m_axi_gmem2_awvalid,
    m_axi_gmem2_bid => m_axi_gmem2_bid,
    m_axi_gmem2_bready => m_axi_gmem2_bready,
    m_axi_gmem2_bresp => m_axi_gmem2_bresp,
    m_axi_gmem2_bvalid => m_axi_gmem2_bvalid,
    m_axi_gmem2_rdata => m_axi_gmem2_rdata,
    m_axi_gmem2_rid => m_axi_gmem2_rid,
    m_axi_gmem2_rlast => m_axi_gmem2_rlast,
    m_axi_gmem2_rready => m_axi_gmem2_rready,
    m_axi_gmem2_rresp => m_axi_gmem2_rresp,
    m_axi_gmem2_rvalid => m_axi_gmem2_rvalid,
    m_axi_gmem2_wdata => m_axi_gmem2_wdata,
    m_axi_gmem2_wid => m_axi_gmem2_wid,
    m_axi_gmem2_wlast => m_axi_gmem2_wlast,
    m_axi_gmem2_wready => m_axi_gmem2_wready,
    m_axi_gmem2_wstrb => m_axi_gmem2_wstrb,
    m_axi_gmem2_wvalid => m_axi_gmem2_wvalid,
    m_axi_gmem3_araddr => m_axi_gmem3_araddr,
    m_axi_gmem3_arburst => m_axi_gmem3_arburst,
    m_axi_gmem3_arcache => m_axi_gmem3_arcache,
    m_axi_gmem3_arid => m_axi_gmem3_arid,
    m_axi_gmem3_arlen => m_axi_gmem3_arlen,
    m_axi_gmem3_arlock => m_axi_gmem3_arlock,
    m_axi_gmem3_arprot => m_axi_gmem3_arprot,
    m_axi_gmem3_arqos => m_axi_gmem3_arqos,
    m_axi_gmem3_arready => m_axi_gmem3_arready,
    m_axi_gmem3_arregion => m_axi_gmem3_arregion,
    m_axi_gmem3_arsize => m_axi_gmem3_arsize,
    m_axi_gmem3_arvalid => m_axi_gmem3_arvalid,
    m_axi_gmem3_awaddr => m_axi_gmem3_awaddr,
    m_axi_gmem3_awburst => m_axi_gmem3_awburst,
    m_axi_gmem3_awcache => m_axi_gmem3_awcache,
    m_axi_gmem3_awid => m_axi_gmem3_awid,
    m_axi_gmem3_awlen => m_axi_gmem3_awlen,
    m_axi_gmem3_awlock => m_axi_gmem3_awlock,
    m_axi_gmem3_awprot => m_axi_gmem3_awprot,
    m_axi_gmem3_awqos => m_axi_gmem3_awqos,
    m_axi_gmem3_awready => m_axi_gmem3_awready,
    m_axi_gmem3_awregion => m_axi_gmem3_awregion,
    m_axi_gmem3_awsize => m_axi_gmem3_awsize,
    m_axi_gmem3_awvalid => m_axi_gmem3_awvalid,
    m_axi_gmem3_bid => m_axi_gmem3_bid,
    m_axi_gmem3_bready => m_axi_gmem3_bready,
    m_axi_gmem3_bresp => m_axi_gmem3_bresp,
    m_axi_gmem3_bvalid => m_axi_gmem3_bvalid,
    m_axi_gmem3_rdata => m_axi_gmem3_rdata,
    m_axi_gmem3_rid => m_axi_gmem3_rid,
    m_axi_gmem3_rlast => m_axi_gmem3_rlast,
    m_axi_gmem3_rready => m_axi_gmem3_rready,
    m_axi_gmem3_rresp => m_axi_gmem3_rresp,
    m_axi_gmem3_rvalid => m_axi_gmem3_rvalid,
    m_axi_gmem3_wdata => m_axi_gmem3_wdata,
    m_axi_gmem3_wid => m_axi_gmem3_wid,
    m_axi_gmem3_wlast => m_axi_gmem3_wlast,
    m_axi_gmem3_wready => m_axi_gmem3_wready,
    m_axi_gmem3_wstrb => m_axi_gmem3_wstrb,
    m_axi_gmem3_wvalid => m_axi_gmem3_wvalid,
    s_axi_control_araddr => s_axi_control_araddr,
    s_axi_control_arready => s_axi_control_arready,
    s_axi_control_arvalid => s_axi_control_arvalid,
    s_axi_control_awaddr => s_axi_control_awaddr,
    s_axi_control_awready => s_axi_control_awready,
    s_axi_control_awvalid => s_axi_control_awvalid,
    s_axi_control_bready => s_axi_control_bready,
    s_axi_control_bresp => s_axi_control_bresp,
    s_axi_control_bvalid => s_axi_control_bvalid,
    s_axi_control_rdata => s_axi_control_rdata,
    s_axi_control_rready => s_axi_control_rready,
    s_axi_control_rresp => s_axi_control_rresp,
    s_axi_control_rvalid => s_axi_control_rvalid,
    s_axi_control_wdata => s_axi_control_wdata,
    s_axi_control_wready => s_axi_control_wready,
    s_axi_control_wstrb => s_axi_control_wstrb,
    s_axi_control_wvalid => s_axi_control_wvalid
  );
-- INST_TAG_END ------  End cut for INSTANTIATION Template  ------

-- You must compile the wrapper file bd_0.vhd when simulating
-- the module, bd_0. When compiling the wrapper file, be sure to
-- reference the VHDL simulation library.
