Program ex3;

type vetor = array [1..10] of integer;
 endnodo= ^nodo; 
 nodo = record
    info: integer; 
    prox: endnodo; 
  end; 

VAR p: endnodo; 
var v: vetor;

Procedure InsereFim(v:vetor; var p: Endnodo);
Var  q, r:endnodo;
var i : integer;
Begin
  i:= 1;
  if (p = nil) then
    begin
      new(p);
      p^.info := v[i];
      p^.prox := nil;
      i:= i+1;
      new(q);
      q^.info := v[i];
      p^.prox := q;
      q^.prox := nil;
      i:= i+1;
    while(i < 11) do
      begin
        new(r);
        r^.info := v[i];    
        r^.prox := nil;
        q^.prox:= r;
        q := r;
        i:= i+1;
      end;
  end
  else
    q:=p;
    while (q^.prox <> nil) do
      q := q^.prox; 
    while(i < 11) do
      begin
        new(r);
        r^.info := v[i];    
        r^.prox := nil;
        q^.prox:= r;
        q := r;
        i:= i+1;
      end;
  END;

procedure MostraLista(p: endnodo);
  begin
    while p <> nil do
    begin
      writeln(p^.info, ' ');
      p := p^.prox;
    end;
  writeln;
end;

  var q : endnodo;
begin

  v[1]:=2;
  v[2]:=4;
  v[3]:=2;
  v[4]:=2;
  v[5]:=8;
  v[6]:=2;
  v[7]:=2;
  v[8]:=21;
  v[9]:=3;
  v[10]:=10;

  new(p);
  p^.info:= 3234;
  new(q);
  p^.prox:= q;
  q^.info:= 234;
  q^.prox:= nil;

InsereFim(v,p);
MostraLista(p);

end.