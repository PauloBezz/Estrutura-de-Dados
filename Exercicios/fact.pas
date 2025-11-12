program fact;
// var
//   i, j: Integer;
//   fat: Int64;

// begin
  // for i := 1 to 200 do
  // begin
  //   if (i mod 2 = 1) then
  //   begin
  //     fat := 1;
  //     for j := 1 to i do
  //       fat := fat * j;
  //     writeln(fat);
  //   end;
  // end;

function fatorial (x: integer): longint;
begin 
   if x = 0 then 
	  fatorial :=  1 
  else 
	  fatorial := x * fatorial (x - 1); 
end; 

begin 
  writeln(fatorial(5));
end.