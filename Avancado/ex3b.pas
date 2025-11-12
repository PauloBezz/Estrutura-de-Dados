Program ex3b;

type
  vetor = array [1..10] of integer;
  endnodo = ^nodo;
  nodo = record
    info: integer;
    prox: endnodo;
  end;

var
  p: endnodo;
  v: vetor;

procedure CriaLista(vet1: vetor; var p: endnodo);
var
  q, r: endnodo;
  cont: integer;
begin
  cont := 1;

  { se a lista já existir, acha o último nó }
  if p <> nil then
  begin
    q := p;
    while (q^.prox <> nil) do
      q := q^.prox;
  end
  else
    q := nil;

  { insere todos os elementos do vetor }
  while (cont <= 10) do
  begin
    new(r);
    r^.info := vet1[cont];
    r^.prox := nil;

    if p = nil then
      p := r         { se for o primeiro nó }
    else
      q^.prox := r;  { encadeia o novo nó ao final }

    q := r;          { atualiza o último nó }
    cont := cont + 1;
  end;
end;

procedure MostraLista(p: endnodo);
begin
  while p <> nil do
  begin
    writeln(p^.info, ' ');
    p := p^.prox;
  end;
  writeln;
end;

begin
  p := nil;

  { inicializa o vetor manualmente }
  v[1]:=4; v[2]:=5; v[3]:=6; v[4]:=8; v[5]:=9;
  v[6]:=7; v[7]:=5; v[8]:=2; v[9]:=4; v[10]:=5;

  CriaLista(v, p);

  writeln('Conteudo da lista encadeada:');
  MostraLista(p);
end.
