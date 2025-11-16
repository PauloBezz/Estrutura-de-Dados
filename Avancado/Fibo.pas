Program Fibo;

function Fibo(x:integer):integer;
begin
  if x < 3 then
    Fibo:= 1
  else
    Fibo:= Fibo(x-1) + Fibo(x-2);
end;

begin
  WriteLn(Fibo(11));
end.