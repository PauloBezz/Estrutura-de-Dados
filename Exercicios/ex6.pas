program ex6;

function tamanho(a:arvore):integer;

begin
  tamanho:=0;
  if a = nil then
      tamanho:= 0
  else
    tamanho := tamanho + 1;
    if a^.esq <> nil then
      tamanho := tamanho + tamanho(a^.esq);
     if a^.dir <> nil then
      tamanho := tamanho + tamanho(a^.dir);
  end;

begin
end.