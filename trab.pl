genitor(X, Y) :- mae(X, Y) ; pai(X, Y).
avo(X, Y) :- genitor(X, Z), genitor(Z, Y).

% Italiana: qualquer antepassado, eh recursivo
tem_direito(X, italiana) :- 
    cidadania(X, italiana).  % Caso base: X tem cidadania italiana diretamente

tem_direito(X, italiana) :- 
    genitor(Genitor, X),     % X tem um genitor (Genitor)
    tem_direito(Genitor, italiana).  % Recursão: verifica se o genitor tem direito

% Reino Unido: pai ou mae apenas, nao eh recursivo
tem_direito(X, britanica) :-
    cidadania(X , britanica);
    genitor(Genitor, X), cidadania(Genitor, britanica).

% Alemanha ou Portugal: avós apenas, tambem nao eh recursiva
tem_direito(X, portuguesa) :-
    cidadania(X, portuguesa);
    avo(Avo, X), cidadania(Avo, portuguesa).

tem_direito(X, alema) :-
    cidadania(X, alema);
    avo(Avo, X), cidadania(Avo, alema).

% Fatos de exemplo
pai(joao, maria).
mae(ana, joao).
pai(carlos, ana).
cidadania(ana, portuguesa).
cidadania(carlos, italiana).
cidadania(pedro, britanica).
mae(maria, julia).
pai(pedro, julia).
cidadania(josefina, alema).
mae(josefina, carlos).