// (2,5) Pontos
// Exercício de Fatorial n>=0, MAAAAS aprendi que isso é igual a n <= 0. Esse é o ideal.

Program ex2;

function Fatorial(n:integer):LongInt;
  begin
    if n <= 0 then    // comparação com o menor resultado e gera 1 apesar de ser 1 ou 0.
      Fatorial := 1
    else
      Fatorial := n * Fatorial(n-1);  // Recursão de números maiores que 1 
  end;

begin
  writeln(Fatorial(5));         // Chamada da função
end.