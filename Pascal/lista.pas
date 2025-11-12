program lista;

type vetor = array[1..10] of integer;
        pilha = record
                   topo : integer;
                   vet : vetor;
end;
var max, num : integer;
      p : pilha;

procedure INIT (var p1: pilha); 
begin
      p1.topo := 0;
end;
function ISFULL(p2: pilha; N: integer):boolean; 
begin
    if (p2.topo = N) then
        ISFULL:= true
    else
        ISFULL := false;
end;
procedure PUSH(var p3: pilha; X: INTEGER); 
begin
    p3.topo := p3.topo +1;
    p3.vet [p3.topo] := X;
end;
function ISEMPTY(p4: pilha):boolean; 
begin
    if (p4.topo = 0) then
       ISEMPTY:= true
    else
      ISEMPTY := false;
end;
procedure POP(var p5: pilha); 
begin
     p5.topo := p5.topo -1;
end;

Begin
    max:=10;
    INIT (p);
while (ISFULL(p,max)<>true) do 
begin 
     readln (num);
     PUSH (p,num); 
   end;
writeln ('saída da pilha');
while (ISEMPTY(p)=false) do
     begin
              writeln(p.vet[p.topo]);
              POP(p);
     end
end.
