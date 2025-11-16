// 1) (2,5) Crie uma função que receba uma lista encadeada simples e
// devolva a quantidade de nodos que contém números ímpares.
// USEM:
program ex4;

// type endnodo = ^nodo;
//     lista = record
//       dado: integer;
//       prox: endnodo;
//     end;

// var p: endnodo; 

// function contaNodo(l:lista):integer;
// begin
//   if l = nil then
//     contaNodo:= 0;
//   if l^.dado MOD 2 <> 0 then
//     contaNodo:= contaNodo + 1;
//   if l^.prox <> nil then
//     contaNodo:= contaNodo + contaNodo(l^.prox);
// end;

//   var q, r: endnodo;
//   cont
// begin

//   new(p);
//   p^.dado:= 2;
//   p^.prox:= nil;
//   new(q);
//   p^.prox:= q;
//   q^.dado:= 3;
//   q^.prox:= nil;
//   while 
//   new(r);
//   r^.dado:= 
//   q: r;

// end.


type
  endnodo = ^nodo;
  nodo = record
    dado: integer;
    prox: endnodo;
  end;

var
  p, ultimo, novo: endnodo;
  vetor: array[1..11] of integer = (1,2,8,17,95,75,8,6,4,57,10);
  i, cont: integer;

// Função que conta os nós com valores ímpares
function contaNodo(l: endnodo): integer;
begin
  if l = nil then
    contaNodo := 0
  else if l^.dado mod 2 <> 0 then
    contaNodo := 1 + contaNodo(l^.prox)
  else
    contaNodo := contaNodo(l^.prox);
end;

begin
  // Criando a lista encadeada a partir do vetor
  p := nil;
  ultimo := nil;

  for i := 1 to 10 do
  begin
    new(novo);
    novo^.dado := vetor[i];
    novo^.prox := nil;

    if p = nil then
      p := novo  // Primeiro nó da lista
    else
      ultimo^.prox := novo;  // Encadeando

    ultimo := novo;  // Atualizando último nó
  end;

  // Chamando a função
  cont := contaNodo(p);
  writeln('Quantidade de nos com numeros impares: ', cont);
end.
