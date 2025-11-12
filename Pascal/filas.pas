program filas;

type vetor = array[1..10] of integer;
         
  fila = record
    ini : integer;
    fim : integer;
    vet : vetor;
end;

var f:fila;  lido, max:integer;  
  
procedure fcriar (var f: fila);
begin 
  f.ini := 1; 
  f.fim := 0;
end;
  
function fvazia (f: fila): boolean; 
begin
   if f.ini > f.fim then
     	fvazia := true
   else
         fvazia := false;
 end; 

function fcheia (f: fila; max:integer): boolean;
begin
 if f.fim = max then
    fcheia := true
 else
    fcheia := false;
end;

procedure dequeue (var f: fila);
begin
 if fvazia(f) = true then
   writeln ('fila vazia')
 else
   f.ini := f.ini + 1;
end;

procedure enqueue (var f: fila; w: integer);
begin
 if fcheia (f,max) = true then
    writeln ('fila cheia')
 else
     begin
        f.fim:=f.fim+1;
        f.vet[f.fim] := w;
    end;
end;

Begin
  max:=9;
  fcriar(f);

  while(fcheia(f,max) <> true) do
     begin
         write ('Entre numero para empilhar=');
         readln(lido);
         enqueue(f,lido);
     end;

while(fvazia(f) <> true) do
     begin
         write('VET[',f.ini,']=',f.vet[f.ini],'  ');
         dequeue(f);
     end;
      writeln('   FIM DE PROGRAMA');
end.
