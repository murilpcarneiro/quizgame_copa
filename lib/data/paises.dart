class Pais {
  final String nome;
  final String sigla;
  final String codigoIso;

  const Pais({
    required this.nome,
    required this.sigla,
    required this.codigoIso,
  });
}

// As 48 seleções classificadas para a Copa do Mundo 2026 (EUA/México/Canadá).
// codigoIso é usado para montar a URL da bandeira (via flagcdn.com).
const List<Pais> paisesCopa2026 = [
  Pais(nome: 'África do Sul', sigla: 'RSA', codigoIso: 'za'),
  Pais(nome: 'Alemanha', sigla: 'GER', codigoIso: 'de'),
  Pais(nome: 'Arábia Saudita', sigla: 'KSA', codigoIso: 'sa'),
  Pais(nome: 'Argélia', sigla: 'ALG', codigoIso: 'dz'),
  Pais(nome: 'Argentina', sigla: 'ARG', codigoIso: 'ar'),
  Pais(nome: 'Austrália', sigla: 'AUS', codigoIso: 'au'),
  Pais(nome: 'Áustria', sigla: 'AUT', codigoIso: 'at'),
  Pais(nome: 'Bélgica', sigla: 'BEL', codigoIso: 'be'),
  Pais(nome: 'Bósnia e Herzegovina', sigla: 'BIH', codigoIso: 'ba'),
  Pais(nome: 'Brasil', sigla: 'BRA', codigoIso: 'br'),
  Pais(nome: 'Cabo Verde', sigla: 'CPV', codigoIso: 'cv'),
  Pais(nome: 'Canadá', sigla: 'CAN', codigoIso: 'ca'),
  Pais(nome: 'Catar', sigla: 'QAT', codigoIso: 'qa'),
  Pais(nome: 'Colômbia', sigla: 'COL', codigoIso: 'co'),
  Pais(nome: 'Coreia do Sul', sigla: 'KOR', codigoIso: 'kr'),
  Pais(nome: 'Costa do Marfim', sigla: 'CIV', codigoIso: 'ci'),
  Pais(nome: 'Croácia', sigla: 'CRO', codigoIso: 'hr'),
  Pais(nome: 'Curaçao', sigla: 'CUW', codigoIso: 'cw'),
  Pais(nome: 'Egito', sigla: 'EGY', codigoIso: 'eg'),
  Pais(nome: 'Equador', sigla: 'ECU', codigoIso: 'ec'),
  Pais(nome: 'Escócia', sigla: 'SCO', codigoIso: 'gb-sct'),
  Pais(nome: 'Espanha', sigla: 'ESP', codigoIso: 'es'),
  Pais(nome: 'Estados Unidos', sigla: 'USA', codigoIso: 'us'),
  Pais(nome: 'França', sigla: 'FRA', codigoIso: 'fr'),
  Pais(nome: 'Gana', sigla: 'GHA', codigoIso: 'gh'),
  Pais(nome: 'Haiti', sigla: 'HAI', codigoIso: 'ht'),
  Pais(nome: 'Holanda', sigla: 'NED', codigoIso: 'nl'),
  Pais(nome: 'Inglaterra', sigla: 'ENG', codigoIso: 'gb-eng'),
  Pais(nome: 'Irã', sigla: 'IRN', codigoIso: 'ir'),
  Pais(nome: 'Iraque', sigla: 'IRQ', codigoIso: 'iq'),
  Pais(nome: 'Japão', sigla: 'JPN', codigoIso: 'jp'),
  Pais(nome: 'Jordânia', sigla: 'JOR', codigoIso: 'jo'),
  Pais(nome: 'Marrocos', sigla: 'MAR', codigoIso: 'ma'),
  Pais(nome: 'México', sigla: 'MEX', codigoIso: 'mx'),
  Pais(nome: 'Noruega', sigla: 'NOR', codigoIso: 'no'),
  Pais(nome: 'Nova Zelândia', sigla: 'NZL', codigoIso: 'nz'),
  Pais(nome: 'Panamá', sigla: 'PAN', codigoIso: 'pa'),
  Pais(nome: 'Paraguai', sigla: 'PAR', codigoIso: 'py'),
  Pais(nome: 'Portugal', sigla: 'POR', codigoIso: 'pt'),
  Pais(nome: 'República Democrática do Congo', sigla: 'COD', codigoIso: 'cd'),
  Pais(nome: 'República Tcheca', sigla: 'CZE', codigoIso: 'cz'),
  Pais(nome: 'Senegal', sigla: 'SEN', codigoIso: 'sn'),
  Pais(nome: 'Suécia', sigla: 'SWE', codigoIso: 'se'),
  Pais(nome: 'Suíça', sigla: 'SUI', codigoIso: 'ch'),
  Pais(nome: 'Tunísia', sigla: 'TUN', codigoIso: 'tn'),
  Pais(nome: 'Turquia', sigla: 'TUR', codigoIso: 'tr'),
  Pais(nome: 'Uruguai', sigla: 'URU', codigoIso: 'uy'),
  Pais(nome: 'Uzbequistão', sigla: 'UZB', codigoIso: 'uz'),
];
