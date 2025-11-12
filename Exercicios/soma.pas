Program soma;

function soma(x:integer): integer;
begin
  if x < 1 then
    soma := 0
  else 
    soma := x + soma(x - 1);
end;

  var num: integer;
begin 
  write('Escolha um numero: ');
  readln(num);
  writeln('Resultado: ', soma(num));
end.