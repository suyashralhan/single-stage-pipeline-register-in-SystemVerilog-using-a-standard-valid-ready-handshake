`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.02.2026 23:46:36
// Design Name: 
// Module Name: pipeline_register
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module pipeline_register #(parameter WIDTH = 32)
                        (input logic    clk,
                         input logic    rst_n,
                         
                         input logic    in_valid,
                         output logic   in_ready,
                         input logic [WIDTH-1:0]    in_data,
                         
                         output logic   out_valid,
                         input logic    out_ready,
                         output logic [WIDTH-1:0]   out_data);
                         
        assign in_ready = (~out_valid)||out_ready;
        
        always_ff @(posedge clk or negedge rst_n)
            begin
                if(!rst_n)
                    begin
                        out_valid <= 1'b0;
                        out_data <= '0;      
                    end
                    else
                    begin
                        if(in_ready)
                            begin
                                out_valid <= in_valid;
                            end
                                else
                                    begin
                                        if(in_valid)
                                            begin
                                                out_valid <= in_data;
                                            end
                                    end
                            end                       
                    end
            
endmodule
