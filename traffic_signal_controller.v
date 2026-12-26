module tsc_1(
input x, clk,clear,
output reg [1:0]hwy,
output reg [1:0]cntry
    );
    reg [2:0]state;
    reg [2:0]next_state;
    reg [31:0]count;
    
    parameter CLK_FREQ=10;
    parameter RED_TIME=1;
    parameter YELLOW_TIME=3;
    parameter GREEN_TIME=10;
    
    parameter RED=2'b00;
    parameter YELLOW=2'b01;
    parameter GREEN=2'b10;
    
    parameter s0=3'b000;
    parameter s1=3'b001;
    parameter s2=3'b010;
    parameter s3=3'b011;
    parameter s4=3'b100;
    
    always@(*)begin
    case(state)
    
    s0:   begin
          hwy=GREEN;
          cntry=RED;
         end
     s1:   begin
          hwy=YELLOW;
          cntry=RED;
         end
      s2:   begin
          hwy=RED;
          cntry=RED;
         end
        s3:   begin
          hwy=RED;
          cntry=GREEN;
         end
          s4:   begin
          hwy=RED;
          cntry=YELLOW;
         end
         
          default: begin
          hwy=GREEN;
          cntry=RED;
          end
    endcase
    end
    
    always@(posedge clk or posedge clear )begin
    if(clear)
       state<=s0;
       else
       state<=next_state;
       end
       
   always@(posedge clk or posedge clear)begin
       if(clear)
       count<=0;
       else if (next_state != state)
          count<=0;
       else if (state==s0 && x==0)
          count<=0;
       else
          count<=count+1;
       end
          
   always@(*)begin
   case(state)
   s0:begin if(x==1  && count>= GREEN_TIME*CLK_FREQ-1 )
            next_state=s1;
            else
            next_state=s0;
        end
    s1:begin if(count>= YELLOW_TIME*CLK_FREQ-1)
            next_state=s2;
            else
            next_state=s1;
            end
            
     s2:begin if(count>= RED_TIME*CLK_FREQ-1)
            next_state=s3;
            else
            next_state=s2;
            end
            
     s3:begin if (x == 0 && count >= GREEN_TIME*CLK_FREQ - 1)
           next_state = s4;
           else
           next_state = s3;
           end
     s4: begin if(count>= YELLOW_TIME*CLK_FREQ-1)
            next_state=s0;
            else
            next_state=s4;
          end
     default:begin
               next_state=s0;
            end
   endcase
   end
endmodule