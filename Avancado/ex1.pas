Program ex1;
// CONSTRUA UMA PROCEDURE QUE RECEBA UM VETOR v DE 10 ELEMENTOS 
// CONTENDO NÚMEROS INTEIROS E UMA PILHA p. 
// USE OBRIGATORIAMENTE AS ROTINAS DE MANIPULAÇÃO DE PILHA (PUSH, POP, 
// ISEMPTY, ISFULL, INIT) E CRIE A PILHA P A PARTIR DOS ELEMENTOS DO VETOR. 

Type vetor = array[1..10] of integer;
  pilha = record
    vet : vetor;
    topo:integer;
end;

var p:pilha; v:vetor;


procedure INIT (var p: pilha); 
begin
	p.topo := 0;
end;

function ISEMPTY(p: pilha):boolean; 
begin
	if (p.topo = 0) then
		ISEMPTY:= true
	else
		ISEMPTY := false;
end;

function ISFULL(p: pilha; N: integer):boolean; 
begin
	if (p.topo = N) then
		ISFULL:= true
	else
		ISFULL := false;
end;

procedure POP(var p: pilha); 
begin
	p.topo := p.topo -1;
end;

procedure PUSH(var p: pilha; X: INTEGER); 
begin
	p.topo := p.topo +1;
  p.vet [p.topo] := X;
end;

procedure MostraPilha(p: pilha);
var
  i: integer;
begin
  writeln('Conteudo da pilha:');
  for i := 1 to p.topo do
    writeln(p.vet[i]);
end;


// Pontos (2,5) 

procedure CriaP (v:vetor; var p:pilha);
var         // Define as variavéis
  i : integer;
begin
  INIT(p); // Cria pilha
  i := 1;  // índice do while

  while (ISFULL(p, 10) = false) do // condição de enquanto não está cheio faça
  begin
    PUSH(p, v[i]); // Adiciona 1 número do vetor a pilha
    i := i + 1;    // soma um para o controle do while
  end;
end;


begin
  v[1] := 1;
  v[2] := 2;
  v[3] := 3;
  v[4] := 4;
  v[5] := 51;
  v[6] := 6;
  v[7] := 7;
  v[8] := 8;
  v[9] := 19;
  v[10] := 0;



  CriaP(v, p);   { chamada correta }
  writeln('Pilha criada com sucesso!');

  MostraPilha(p);
  

end.