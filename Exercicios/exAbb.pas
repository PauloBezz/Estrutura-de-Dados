// A DESENVOLVA UMA FUNÇÃO QUE RECEBA UMA ABB E DEVOLVA A QUANTIDADE DE NÚMEROS PARES EXISTENTES NA ABB.

Program exAbb;

type arvore=^nodo;
    nodo = record
    dir: arvore;
    info: integer;
    esq: arvore;
end;

function ContFolhas(a:arvore):integer;
begin
  if a = nil then
    ContFolhas := 0
  else if(a^.esq = nil) and (a^.dir = nil) then
    ContFolhas:= 1
  else
    ContFolhas:= ContFolhas(a^.esq) + ContFolhas(a^.dir);
end;



function novoNo(x: integer): arvore;
var
  no: arvore;
begin
  new(no);
  no^.info := x;
  no^.esq := nil;
  no^.dir := nil;
  novoNo := no;
end;

{---- Inserir elemento na ABB ----}
procedure insere(var a: arvore; x: integer);
begin
  if a = nil then
    a := novoNo(x)
  else if x < a^.info then
    insere(a^.esq, x)
  else
    insere(a^.dir, x);
end;

// {---- Função recursiva que conta números impares ----}
// function impares(a: arvore): integer;
// begin
//   if a = nil then
//     impares := 0
//   else
//   begin
//     impares := impares(a^.esq) + impares(a^.dir);
//     if (a^.info mod 2 = 0) then
//       impares := impares + 1;
//   end;
// end;

{---- Programa principal ----}
var
  raiz: arvore;
begin
  raiz := nil;

  { Criando a árvore com alguns valores }
  insere(raiz, 10);
  insere(raiz, 5);
  insere(raiz, 3);
  insere(raiz, 8);
  insere(raiz, 15);
  insere(raiz, 12);
  insere(raiz, 20);

  writeln('Quantidade de filhos:', ContFolhas(raiz) );
end.
















begin
end.


// function impares(a: arvore): integer;
// begin
//   if a = nil then
//     impares := 0
//   else
//   begin
//     impares := impares(a^.esq) + impares(a^.dir);
//     if (a^.info mod 2 <> 0) then
//       impares := impares + 1;
//   end;
// end;
  // writeln('Quantidade de numeros impares na ABB: ', impares(raiz));