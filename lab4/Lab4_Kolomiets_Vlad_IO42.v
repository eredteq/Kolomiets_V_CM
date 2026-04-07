module Lab4_Kolomiets_IO42 (x3, x2, x1,f4_mdnf ,f4_mknf);
  
  input x3, x2, x1;
  output f4_mdnf;
  output f4_mknf;
  
  assign f4_mdnf = ~((~x1) & ~(~x3 & ~x2));
  
  assign f4_mknf = ~(~(~(~x1 & x2) & ~(~x1 & x3)));

endmodule