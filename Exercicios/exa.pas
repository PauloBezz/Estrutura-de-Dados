// A DESENVOLVA UMA FUNÇÃO QUE RECEBA UMA ABB E DEVOLVA A QUANTIDADE DE NÚMEROS PARES EXISTENTES NA ABB.

// B DESENVOLVA UMA FUNÇÃO QUE RECEBA UMA ABB E DEVOLVA A QUANTIDADE DE NODOS EXISTENTES NA ABB.

// C DESENVOLVA UMA FUNÇÃO QUE RECEBA UMA ABB E DEVOLVA O NÚMERO DE FOLHAS EXISTENTES NA ABB.

// program exa;

// type arvore=^nodo;
//     nodo = record
//     dir: arvore;
//     info: integer;
//     esq: arvore;
// end;

// function tamanho(a:arvore):integer;
// var tamanho: integer;
//  begin
//    tamanho:=0;
//    if a = nil then
//    begin
//      tamanho:=0
//    end
//    else
//     tamanho:= tamanho + 1;
//     if a^.esq <> nil then
//         tamanho:= tamanho + tamanho(a^.esq);    
//     if a^.dir <> nil then
//         tamanho:= tamanho + tamanho(a^.dir);

//     tamanho := tamanho;
// end;

// begin

// end.

program exa;

type
  arvore = ^nodo;
  nodo = record
    dir: arvore;
    info: integer;
    esq: arvore;
  end;

function tamanho(a: arvore): integer;
begin
  tamanho := 0;
  if a = nil then
    tamanho := 0
  else
  begin
    tamanho := tamanho + 1;
    if a^.esq <> nil then
      tamanho := tamanho + tamanho(a^.esq);
    if a^.dir <> nil then
      tamanho := tamanho + tamanho(a^.dir);
  end;
end;

function novoNo(valor: integer): arvore;
var
  temp: arvore;
begin
  new(temp);
  temp^.info := valor;
  temp^.esq := nil;
  temp^.dir := nil;
  novoNo := temp;
end;

procedure criarArvore(var a: arvore);
begin
  a := novoNo(10);
  a^.esq := novoNo(5);
  a^.dir := novoNo(15);
  a^.esq^.esq := novoNo(2);
  a^.esq^.dir := novoNo(7);
  a^.dir^.esq := novoNo(12);
  a^.dir^.dir := novoNo(18);                  
end;

procedure mostrarPreOrdem(a: arvore);
begin
  if a <> nil then
  begin
    write(a^.info, ' ');
    mostrarPreOrdem(a^.esq);
    mostrarPreOrdem(a^.dir);
  end;
end;

var
  raiz: arvore;
begin
  raiz := nil;
  criarArvore(raiz);

  writeln('Elementos da arvore (pre-ordem):');
  mostrarPreOrdem(raiz);

  writeln;
  writeln('Tamanho da arvore: ', tamanho(raiz));
end.
