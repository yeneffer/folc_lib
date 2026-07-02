-- ============================================================================
-- FolcLib — Migration 0005: seed de conteudos diversos do acervo (RF03/RF08)
-- 4 poemas, 5 lendas, 5 textos, 10 receitas e 10 musicas, diversificados
-- entre estados/regioes do Brasil. Todos aprovados (status='aprovado') e
-- com autor_id apontando para o colaborador de teste da migration 0003.
-- Seed de desenvolvimento — nao aplicar a um projeto Supabase de producao.
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Poemas (4)
-- ----------------------------------------------------------------------------
insert into public.contents (id, titulo, descricao, tipo, status, autor_id, origem_cultural, estado, pedagogico, published_at)
values
  ('b0000001-0000-0000-0000-000000000001', 'Cordel do Sertao e da Esperanca',
   'Poema em versos de cordel, forma tradicional da literatura popular nordestina, impressa em folhetos e cantada nas feiras livres. Fala da seca que castiga o sertao, da fe do povo cearense e da esperanca renovada a cada chuva que molha a caatinga. O cordel nasceu da tradicao oral dos repentistas e ganhou as xilogravuras que ilustram capas coloridas, sendo hoje reconhecido como patrimonio cultural imaterial do Brasil, presente em feiras, escolas e festivais literarios por todo o pais.',
   'poema', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Nordeste', 'CE', true, now()),

  ('b0000001-0000-0000-0000-000000000002', 'Trova do Boto Encantado',
   'Poema inspirado na lenda amazonica do boto cor-de-rosa, que se transforma em um belo rapaz nas noites de festa junina para seduzir as mocas ribeirinhas. Os versos narram o luar refletido no rio, o som do batuque distante e o misterio das aguas escuras do Amazonas. Contada de geracao em geracao pelos ribeirinhos, a lenda expressa o respeito e o temor que as comunidades tem pelo rio, fonte de vida e tambem de perigo, e permanece viva na cultura popular do Norte do Brasil.',
   'poema', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Norte', 'AM', false, now()),

  ('b0000001-0000-0000-0000-000000000003', 'Payada da Fronteira',
   'Poema no estilo da payada gaucha, disputa poetica improvisada ao som da viola entre payadores nos pagos do Rio Grande do Sul. Os versos exaltam o pampa, o cavalo crioulo, o mate compartilhado na roda de amigos e a saudade da vida no campo. A tradicao da payada chegou ao Brasil vinda da fronteira com o Uruguai e a Argentina, e ainda hoje e celebrada em rodeios e festivais de tradicao gaucha, mantendo viva a cultura do gaucho brasileiro.',
   'poema', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Sul', 'RS', true, now()),

  ('b0000001-0000-0000-0000-000000000004', 'Poema da Congada',
   'Poema que celebra a congada, festa afro-brasileira encontrada em varias cidades de Minas Gerais, na qual ternos de congo desfilam ao som de tambores, caixas e reco-recos em devocao a Nossa Senhora do Rosario e a Sao Benedito. Os versos descrevem as coroas, as espadas de madeira e os passos de danca que remontam a memoria da diaspora africana. A congada mistura fe catolica e heranca africana, sendo uma das mais importantes manifestacoes de cultura popular do interior mineiro.',
   'poema', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Sudeste', 'MG', false, now())
on conflict (id) do nothing;

-- ----------------------------------------------------------------------------
-- Lendas (5)
-- ----------------------------------------------------------------------------
insert into public.contents (id, titulo, descricao, tipo, status, autor_id, origem_cultural, estado, pedagogico, published_at)
values
  ('b0000002-0000-0000-0000-000000000001', 'Boitata, a Serpente de Fogo',
   'Lenda de origem tupi-guarani muito contada no Centro-Oeste e no Pantanal mato-grossense. Conta-se que o Boitata e uma cobra de fogo, formada a partir dos olhos de animais mortos em queimadas, que vaga a noite pelos campos para proteger a natureza e punir quem provoca incendios. Seus olhos brilhantes seriam confundidos por muitos com as luzes misteriosas vistas no horizonte durante a noite. A lenda carrega um forte apelo ambiental, lembrando a importancia de proteger as matas e os campos do fogo.',
   'lenda', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Centro-Oeste', 'MT', true, now()),

  ('b0000002-0000-0000-0000-000000000002', 'Curupira, Guardiao da Mata',
   'O Curupira e um dos seres mais conhecidos do folclore brasileiro, especialmente nas florestas do Para e de toda a Amazonia. Descrito como um menino de cabelos vermelhos e pes virados para tras, ele protege a floresta e os animais, confundindo cacadores e madeireiros que tentam destruir a mata. Suas pegadas ao contrario fazem quem o persegue andar na direcao errada. A lenda reforca valores de respeito ambiental e e usada ate hoje em campanhas de preservacao da floresta amazonica.',
   'lenda', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Norte', 'PA', true, now()),

  ('b0000002-0000-0000-0000-000000000003', 'Iara, a Mae das Aguas',
   'A Iara e a sereia dos rios amazonenses, uma mulher de cabelos longos e canto encantador que vive nas aguas do Rio Negro e de outros rios do Amazonas. Segundo a lenda, pescadores que ouvem seu canto sao atraidos para as profundezas e nunca mais retornam. A figura de Iara mistura elementos indigenas e europeus, unindo a mae-dagua tupi com a sereia trazida pelos colonizadores portugueses. Ate hoje e uma das lendas mais contadas as criancas ribeirinhas do Norte do Brasil.',
   'lenda', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Norte', 'AM', false, now()),

  ('b0000002-0000-0000-0000-000000000004', 'A Mula sem Cabeca',
   'Lenda muito difundida no interior de Minas Gerais e em varias regioes do Brasil, contando a historia de uma mulher amaldicoada, transformada em uma mula que solta fogo pelo pescoco nas noites de quinta para sexta-feira. O relincho apavorante e o cheiro de enxofre seriam sinais de sua passagem pelas estradas de terra. A lenda e usada tradicionalmente para desestimular relacionamentos considerados proibidos e ainda povoa o imaginario popular do interior mineiro.',
   'lenda', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Sudeste', 'MG', false, now()),

  ('b0000002-0000-0000-0000-000000000005', 'A Cuca do Sitio',
   'A Cuca e uma figura do folclore brasileiro representada como um jacare que se transforma em bruxa, usada tradicionalmente para assustar criancas que nao querem dormir. Popularizada no interior de Sao Paulo e em todo o pais pelas historias de Monteiro Lobato, a personagem carrega uma cantiga de ninar conhecida em todo o Brasil. Apesar do carater assustador, a lenda da Cuca tambem e usada de forma ludica em livros infantis e programas de televisao, fazendo parte da memoria afetiva de geracoes de brasileiros.',
   'lenda', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Sudeste', 'SP', true, now())
on conflict (id) do nothing;

-- ----------------------------------------------------------------------------
-- Textos (5)
-- ----------------------------------------------------------------------------
insert into public.contents (id, titulo, descricao, tipo, status, autor_id, origem_cultural, estado, pedagogico, published_at)
values
  ('b0000003-0000-0000-0000-000000000001', 'Bumba Meu Boi do Maranhao',
   'O Bumba Meu Boi e uma das maiores manifestacoes populares do Brasil, com apresentacoes marcantes no Maranhao entre os meses de junho e agosto. A festa reune musica, danca e teatro popular em torno da historia da morte e ressurreicao de um boi, envolvendo personagens como Pai Francisco e Mae Catirina. Cada sotaque maranhense (de zabumba, de matraca, de orquestra, entre outros) tem instrumentos e ritmos proprios. Reconhecido como patrimonio cultural imaterial do Brasil, o Bumba Meu Boi mobiliza milhares de brincantes e e uma das expressoes mais fortes da identidade maranhense.',
   'texto', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Nordeste', 'MA', true, now()),

  ('b0000003-0000-0000-0000-000000000002', 'Frevo, o Carnaval de Pernambuco',
   'O frevo e um genero musical e uma danca energica, nascido no Recife no final do seculo dezenove, misturando marchas militares, maxixe e capoeira. Dancado com sombrinhas coloridas, o frevo e a trilha sonora do carnaval de Pernambuco, animando multidoes nas ruas do Recife e de Olinda. Seus passos acrobaticos, chamados de passo do frevo, exigem flexibilidade e energia dos dancarinos. Declarado patrimonio cultural imaterial da humanidade pela Unesco, o frevo representa um dos simbolos mais fortes da cultura popular pernambucana.',
   'texto', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Nordeste', 'PE', true, now()),

  ('b0000003-0000-0000-0000-000000000003', 'Festa do Divino Espirito Santo',
   'A Festa do Divino Espirito Santo e uma celebracao catolica popular presente em varias cidades do litoral de Santa Catarina, trazida pelos colonizadores acorianos no seculo dezoito. A festa envolve a coroacao de um imperador ou imperatriz, procissoes, bandeiras vermelhas, foliões que percorrem as casas pedindo doacoes e uma grande festa comunitaria ao final. A tradicao mistura fe, musica e culinaria tipica, reunindo geracoes de familias em torno da devocao ao Divino Espirito Santo, sendo um dos eventos mais tradicionais do calendario catarinense.',
   'texto', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Sul', 'SC', false, now()),

  ('b0000003-0000-0000-0000-000000000004', 'Capoeira, Arte e Resistencia',
   'A capoeira nasceu entre os povos escravizados africanos no Brasil colonial, especialmente na Bahia, como forma de resistencia disfarçada de danca e jogo. Combina movimentos de luta, acrobacias, musica e canto, acompanhada pelo som do berimbau, do pandeiro e do atabaque, dentro da roda formada pelos participantes. Reconhecida como patrimonio cultural imaterial da humanidade pela Unesco, a capoeira e hoje praticada em todo o mundo, mas mantem em Salvador um de seus principais bercos, com mestres tradicionais que preservam a memoria dessa arte afro-brasileira.',
   'texto', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Nordeste', 'BA', true, now()),

  ('b0000003-0000-0000-0000-000000000005', 'Festas Juninas na Paraiba',
   'As festas juninas sao uma das maiores celebracoes populares do Nordeste, com destaque para as tradicionais quadrilhas juninas da Paraiba, que disputam campeonatos com coreografias elaboradas contando historias de casamento no rocado. As festas homenageiam Santo Antonio, Sao Joao e Sao Pedro, reunindo fogueiras, comidas tipicas de milho, forro pe de serra e trajes caipiras coloridos. Cidades como Campina Grande organizam um dos maiores festejos juninos do mundo, atraindo visitantes de todo o Brasil para vivenciar essa tradicao genuinamente nordestina.',
   'texto', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Nordeste', 'PB', false, now())
on conflict (id) do nothing;

-- ----------------------------------------------------------------------------
-- Receitas (10) — metadata com ingredientes e modo de preparo (RF03)
-- ----------------------------------------------------------------------------
insert into public.contents (id, titulo, descricao, tipo, status, autor_id, origem_cultural, estado, pedagogico, published_at, metadata)
values
  ('b0000004-0000-0000-0000-000000000001', 'Feijoada Completa',
   'A feijoada e considerada o prato mais tradicional da culinaria brasileira, com raizes no Rio de Janeiro, onde se consolidou como prato de domingo servido com arroz, couve refogada, farofa e laranja. Feita com feijao preto cozido lentamente com diferentes cortes de carne de porco e boi, a receita reflete a mistura de ingredientes da culinaria afro-brasileira e portuguesa. Servida tradicionalmente em rodas de amigos e familia, a feijoada carioca virou simbolo nacional, presente em botecos e restaurantes por todo o Brasil aos sabados e domingos.',
   'receita', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Sudeste', 'RJ', false, now(),
   jsonb_build_object(
     'ingredientes', array['500g de feijao preto','200g de carne seca','200g de linguica calabresa','150g de costelinha de porco','1 paio','2 folhas de louro','1 cebola picada','3 dentes de alho','sal e pimenta a gosto'],
     'modoPreparo', 'Deixe o feijao e as carnes salgadas de molho de um dia para o outro, trocando a agua algumas vezes. Cozinhe o feijao em panela de pressao por cerca de 40 minutos. Em outra panela, refogue a cebola e o alho, adicione as carnes cortadas em pedacos e doure bem. Junte o feijao cozido com o caldo, acerte o sal e cozinhe em fogo baixo por mais 40 minutos, ate engrossar. Sirva quente com arroz branco, couve refogada, farofa torrada e rodelas de laranja.'
   )),

  ('b0000004-0000-0000-0000-000000000002', 'Acaraje',
   'O acaraje e um dos pratos mais emblematicos da culinaria baiana, feito a partir de bolinhos de feijao fradinho fritos no azeite de dende e recheados com vatapa, caruru, camarao seco e pimenta. Vendido tradicionalmente pelas baianas de acaraje, vestidas com trajes brancos que remetem a religiosidade afro-brasileira, o prato tem origem nos cultos do candomble, sendo oferecido a Iansa. Reconhecido como patrimonio cultural do Brasil, o acaraje e vendido em tabuleiros nas ruas de Salvador ha mais de dois seculos, atraindo moradores e turistas.',
   'receita', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Nordeste', 'BA', true, now(),
   jsonb_build_object(
     'ingredientes', array['2 xicaras de feijao fradinho descascado','1 cebola','sal a gosto','azeite de dende para fritar','vatapa para recheio','camarao seco','pimenta a gosto'],
     'modoPreparo', 'Deixe o feijao fradinho de molho por algumas horas e retire as cascas esfregando os graos. Bata o feijao com a cebola no liquidificador ate formar uma massa lisa e uniforme, temperando com sal. Bata a massa com uma colher para incorporar ar e deixar o bolinho leve. Aqueca bastante azeite de dende em fogo medio e frite colheradas da massa ate dourarem por igual. Corte o acaraje ao meio e recheie com vatapa, camarao seco e pimenta a gosto.'
   )),

  ('b0000004-0000-0000-0000-000000000003', 'Pao de Queijo',
   'O pao de queijo e um dos simbolos gastronomicos de Minas Gerais, feito com polvilho azedo e queijo minas curado, resultando em uma casquinha crocante por fora e macia por dentro. Criado provavelmente no seculo dezoito nas fazendas mineiras, onde se aproveitava a mandioca e o queijo produzidos localmente, o pao de queijo se espalhou por todo o Brasil e hoje e vendido em padarias, lanchonetes e aeroportos do pais inteiro. Tradicionalmente servido no cafe da manha ou no lanche da tarde, acompanhado de cafezinho, o quitute mineiro conquistou paladares dentro e fora do Brasil.',
   'receita', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Sudeste', 'MG', true, now(),
   jsonb_build_object(
     'ingredientes', array['500g de polvilho azedo','1 xicara de oleo','1 xicara de leite','1 xicara de agua','2 ovos','300g de queijo minas meia cura ralado','sal a gosto'],
     'modoPreparo', 'Ferva o leite, a agua, o oleo e o sal juntos. Despeje a mistura quente sobre o polvilho e mexa ate formar uma massa grudenta. Deixe esfriar um pouco e adicione os ovos, um de cada vez, misturando bem. Junte o queijo ralado e sove a massa ate ficar homogenea. Modele bolinhas com as maos untadas e coloque em uma assadeira. Asse em forno preaquecido a 180 graus por cerca de 25 minutos, ate dourarem por fora e ficarem macios por dentro.'
   )),

  ('b0000004-0000-0000-0000-000000000004', 'Churrasco Gaucho',
   'O churrasco gaucho e uma tradicao centenaria do Rio Grande do Sul, herdada dos tropeiros e estancieiros que assavam carne em fogo de chao durante as longas jornadas pelos campos do pampa. Servido tradicionalmente em rodizio, com diferentes cortes assados lentamente no espeto sobre brasas, o churrasco gaucho valoriza a carne temperada apenas com sal grosso, respeitando o sabor natural do produto. Acompanhado de pao caseiro, saladas e do inseparavel chimarrao, o churrasco reune familias e amigos nos finais de semana e se tornou um dos pratos mais representativos da culinaria brasileira em todo o mundo.',
   'receita', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Sul', 'RS', false, now(),
   jsonb_build_object(
     'ingredientes', array['2kg de picanha','1kg de costela bovina','1kg de linguica gaucha','sal grosso a gosto','carvao para o fogo'],
     'modoPreparo', 'Acenda o fogo com antecedencia para formar uma boa brasa, sem chamas altas. Tempere as carnes apenas com sal grosso, espalhando por igual. Espete os cortes e posicione proximo a brasa, virando aos poucos para assar por igual, comecando pelos cortes mais duros e deixando a picanha para o final. Sirva fatiado em tabuas de madeira, acompanhado de pao, saladas frescas e chimarrao, respeitando o ritmo tranquilo do churrasco gaucho tradicional.'
   )),

  ('b0000004-0000-0000-0000-000000000005', 'Baiao de Dois',
   'O baiao de dois e um prato tradicional da Paraiba e de todo o sertao nordestino, feito com arroz e feijao de corda cozidos juntos, misturados com queijo coalho e as vezes carne de sol desfiada. O nome faz referencia a uniao dos dois ingredientes principais na mesma panela, uma solucao pratica e saborosa criada pelos sertanejos para aproveitar o que a terra seca oferecia. Servido em festas juninas e no dia a dia das familias nordestinas, o baiao de dois e um prato que representa a simplicidade e a criatividade da culinaria do sertao paraibano.',
   'receita', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Nordeste', 'PB', true, now(),
   jsonb_build_object(
     'ingredientes', array['2 xicaras de feijao de corda cozido','2 xicaras de arroz cozido','200g de queijo coalho em cubos','200g de carne de sol desfiada','1 cebola picada','coentro a gosto'],
     'modoPreparo', 'Refogue a cebola em um pouco de oleo ate ficar transparente e adicione a carne de sol desfiada, deixando dourar levemente. Junte o feijao de corda cozido com um pouco do caldo e misture bem. Adicione o arroz cozido, envolvendo tudo com cuidado para nao amassar os graos. Por ultimo, junte o queijo coalho em cubos e o coentro picado, misturando ate derreter levemente. Sirva quente, acompanhado de torresmo ou carne assada.'
   )),

  ('b0000004-0000-0000-0000-000000000006', 'Tacaca',
   'O tacaca e um prato tipico do Para, muito consumido nas ruas de Belem ao entardecer, servido quente em cuias de barro por vendedoras conhecidas como tacacazeiras. Feito com tucupi, goma de mandioca, jambu (a erva que causa uma sensacao de formigamento na boca) e camarao seco, o tacaca tem origem indigena e reflete a riqueza dos ingredientes amazonicos. Considerado mais uma bebida do que uma sopa, o tacaca e apreciado principalmente no fim de tarde e a noite, sendo um dos pratos mais caracteristicos e originais da culinaria do Norte do Brasil.',
   'receita', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Norte', 'PA', false, now(),
   jsonb_build_object(
     'ingredientes', array['1 litro de tucupi','200g de goma de tapioca','2 macos de jambu','300g de camarao seco','pimenta de cheiro a gosto','sal a gosto'],
     'modoPreparo', 'Cozinhe o tucupi em fogo baixo com sal e pimenta por cerca de 20 minutos para reduzir o amargor. Dissolva a goma de tapioca em agua fria e junte ao tucupi fervente, mexendo sempre ate engrossar como um creme. Cozinhe o jambu rapidamente em agua fervente ate murchar e reserve. Refogue os camaroes secos rapidamente. Sirva o tacaca bem quente em cuias, adicionando o jambu cozido e os camaroes por cima.'
   )),

  ('b0000004-0000-0000-0000-000000000007', 'Barreado',
   'O barreado e o prato mais tradicional do litoral do Parana, especialmente da cidade de Morretes, preparado desde a epoca colonial pelos pescadores e tropeiros da regiao. A receita consiste em pedacos de carne bovina cozidos lentamente por muitas horas em uma panela de barro vedada com uma massa de farinha, o que da origem ao nome barreado. O resultado e uma carne extremamente macia e desfiada, servida com farinha de mandioca, banana e arroz branco. Tradicionalmente preparado para as festividades de carnaval, o barreado tornou-se um dos pratos mais procurados por quem visita o litoral paranaense.',
   'receita', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Sul', 'PR', true, now(),
   jsonb_build_object(
     'ingredientes', array['2kg de carne bovina em cubos (musculo e acem)','200g de bacon em cubos','2 cebolas picadas','4 dentes de alho','cominho e pimenta do reino a gosto','farinha de mandioca para acompanhar'],
     'modoPreparo', 'Em uma panela de barro, disponha camadas alternadas de carne, bacon, cebola e alho, temperando com cominho, pimenta e sal. Vede bem a tampa da panela com uma massa de farinha e agua para nao deixar escapar o vapor. Cozinhe em fogo baixo por cerca de dez a doze horas, sem abrir a panela. Ao final, desfie a carne no proprio caldo formado durante o cozimento. Sirva quente com farinha de mandioca, banana e arroz branco.'
   )),

  ('b0000004-0000-0000-0000-000000000008', 'Cuscuz Nordestino',
   'O cuscuz nordestino e um dos pratos mais tradicionais do cafe da manha no Ceara e em todo o sertao nordestino, feito com fuba de milho cozido no vapor em uma cuscuzeira. Diferente do cuscuz marroquino, a versao brasileira tem origem indigena, adaptada ao longo dos seculos com a chegada de novos ingredientes. Servido geralmente com ovo frito, queijo coalho, manteiga de garrafa ou leite, o cuscuz e um prato versatil que acompanha tanto o cafe da manha quanto o jantar das familias cearenses, sendo um alimento simples, nutritivo e profundamente ligado a identidade sertaneja.',
   'receita', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Nordeste', 'CE', false, now(),
   jsonb_build_object(
     'ingredientes', array['2 xicaras de fuba de milho','1 xicara de agua','sal a gosto','manteiga de garrafa ou queijo coalho para servir'],
     'modoPreparo', 'Umedeca o fuba de milho com agua e sal ate ficar com uma textura de farofa umida, sem empapar. Coloque a mistura na parte superior da cuscuzeira, sobre a agua fervente da parte inferior, sem compactar demais para permitir a passagem do vapor. Cozinhe em fogo medio por cerca de 20 a 30 minutos, ate o fuba ficar cozido e soltinho. Desenforme em um prato e sirva quente, acompanhado de manteiga de garrafa, queijo coalho ou ovo frito.'
   )),

  ('b0000004-0000-0000-0000-000000000009', 'Arroz com Pequi',
   'O arroz com pequi e um dos pratos mais representativos da culinaria goiana, preparado com o fruto do pequizeiro, arvore tipica do Cerrado brasileiro. O pequi tem um sabor e aroma bem marcantes e deve ser consumido com cuidado, pois seu caroco possui espinhos internos. O prato costuma ser preparado durante a safra do pequi, entre os meses de outubro e janeiro, sendo servido em festas familiares e restaurantes tipicos de Goias. Alem de saboroso, o pequi carrega forte valor simbolico para a identidade do povo goiano, representando a relacao intima entre a culinaria local e o bioma do Cerrado.',
   'receita', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Centro-Oeste', 'GO', true, now(),
   jsonb_build_object(
     'ingredientes', array['2 xicaras de arroz','8 carocos de pequi','1 cebola picada','2 dentes de alho','oleo a gosto','sal a gosto'],
     'modoPreparo', 'Lave bem os carocos de pequi e cozinhe em agua com sal por cerca de 30 minutos para amaciar a polpa externa. Em uma panela, refogue a cebola e o alho no oleo ate dourar levemente. Adicione o arroz lavado e refogue por dois minutos. Junte os carocos de pequi cozidos e agua quente na proporcao usual do arroz. Cozinhe em fogo baixo ate o arroz ficar macio e a agua secar, mexendo ocasionalmente. Sirva quente, avisando sobre os espinhos internos do pequi.'
   )),

  ('b0000004-0000-0000-0000-000000000010', 'Moqueca Capixaba',
   'A moqueca capixaba e um dos pratos mais famosos do Espirito Santo, preparada tradicionalmente em uma panela de barro chamada panela de pedra-sabao, sem o uso de azeite de dende ou leite de coco, diferenciando-se da versao baiana. O peixe ou frutos do mar sao cozidos com tomate, cebola, coentro e urucum, que da a cor amarelada caracteristica ao prato. Criada pelos indigenas que habitavam a regiao antes da colonizacao, a receita foi adaptada ao longo dos seculos e hoje e reconhecida como patrimonio cultural do Espirito Santo, sendo servida com arroz branco e pirao feito com o proprio caldo da moqueca.',
   'receita', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Sudeste', 'ES', false, now(),
   jsonb_build_object(
     'ingredientes', array['1kg de peixe em postas (badejo ou robalo)','3 tomates fatiados','1 cebola fatiada','coentro a gosto','1 colher de sopa de urucum ou colorau','sal e limao a gosto'],
     'modoPreparo', 'Tempere o peixe com sal e limao e deixe descansar por alguns minutos. Na panela de barro, disponha uma camada de cebola e tomate, coloque o peixe por cima e cubra com mais cebola, tomate e coentro. Regue com o urucum dissolvido em um pouco de agua. Cozinhe em fogo medio, sem mexer, apenas balancando a panela de vez em quando, por cerca de 20 minutos. Sirva quente na propria panela, acompanhado de arroz branco e pirao feito com o caldo da moqueca.'
   ))
on conflict (id) do nothing;

-- ----------------------------------------------------------------------------
-- Musicas (10)
-- ----------------------------------------------------------------------------
insert into public.contents (id, titulo, descricao, tipo, status, autor_id, origem_cultural, estado, pedagogico, published_at)
values
  ('b0000005-0000-0000-0000-000000000001', 'Maracatu',
   'O maracatu e uma manifestacao afro-brasileira originaria de Pernambuco, que combina musica, danca e teatro em cortejos que remontam as coroacoes dos reis do Congo durante o periodo colonial. O maracatu de baque virado, mais conhecido, e marcado pelos tambores alfaias, sons graves e potentes, e pelo brilho das indumentarias reais dos personagens que desfilam pelas ruas do Recife e de Olinda, especialmente durante o carnaval. A manifestacao carrega forte simbolismo de resistencia e ancestralidade negra, sendo reconhecida como patrimonio cultural imaterial do Brasil.',
   'musica', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Nordeste', 'PE', true, now()),

  ('b0000005-0000-0000-0000-000000000002', 'Forro Pe de Serra',
   'O forro pe de serra e um genero musical nascido no interior do Nordeste, tocado tradicionalmente com sanfona, zabumba e triangulo, formando o trio que caracteriza o estilo. Popularizado nacionalmente por Luiz Gonzaga, o Rei do Baiao, o forro pe de serra embala as festas juninas com ritmos como baiao, xote e xaxado, retratando a vida no sertao, a seca, o amor e a saudade da terra natal. No Ceara, o genero segue vivo em festas populares espalhadas pelas cidades do interior, mantendo viva uma das tradicoes musicais mais genuinamente brasileiras.',
   'musica', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Nordeste', 'CE', false, now()),

  ('b0000005-0000-0000-0000-000000000003', 'Carimbo',
   'O carimbo e um ritmo tradicional do Para, que combina influencias indigenas, africanas e portuguesas, dancado em roda ao som de tambores chamados curimbos, maracas e banjo. O nome do genero vem justamente do tambor principal, cujo som marcado conduz os passos dos dancarinos, muitas vezes usando saias rodadas coloridas. Originado nas comunidades ribeirinhas amazonicas, o carimbo era tradicionalmente dancado apos a pesca ou a colheita, como forma de celebracao coletiva, e influenciou generos musicais mais modernos da regiao amazonica.',
   'musica', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Norte', 'PA', true, now()),

  ('b0000005-0000-0000-0000-000000000004', 'Chorinho',
   'O choro, ou chorinho, e um genero musical instrumental nascido no Rio de Janeiro no final do seculo dezenove, considerado uma das primeiras expressoes genuinamente brasileiras de musica popular urbana. Tocado geralmente com violao de sete cordas, cavaquinho, flauta e pandeiro, o choro combina virtuosismo instrumental com melodias alegres e improvisos elaborados, influenciado por generos europeus como a polca e a valsa, misturados a sincopa afro-brasileira. Compositores como Pixinguinha ajudaram a consolidar o genero, que ainda hoje reune rodas de choro pelo Rio de Janeiro.',
   'musica', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Sudeste', 'RJ', false, now()),

  ('b0000005-0000-0000-0000-000000000005', 'Moda de Viola',
   'A moda de viola e um genero musical caipira tradicional do interior de Sao Paulo, tocado em duplas que cantam em tercas harmonicas, acompanhadas pela viola caipira de dez cordas. As letras tratam da vida no campo, da relacao do homem com a terra, do amor simples e da saudade, refletindo o cotidiano das comunidades rurais paulistas. A moda de viola tem raizes profundas na cultura caipira formada desde os tempos dos bandeirantes e permanece viva em festas do interior, rodeios e encontros de viola, sendo uma das expressoes musicais mais autenticas da cultura rural do Sudeste brasileiro.',
   'musica', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Sudeste', 'SP', true, now()),

  ('b0000005-0000-0000-0000-000000000006', 'Fandango Gaucho',
   'O fandango e uma tradicao musical e de danca presente no Rio Grande do Sul, trazida pela influencia da colonizacao acoriana e espanhola nas regioes de fronteira. Dancado em pares, ao som de sanfona, violao e pandeiro, o fandango gaucho envolve coreografias marcadas e batidas ritmicas dos pes no assoalho de madeira, reunindo comunidades inteiras em festas comunitarias. A tradicao permanece viva principalmente nas regioes de fronteira com o Uruguai e a Argentina, sendo celebrada em festivais de tradicao gauchesca que buscam preservar essa expressao cultural do extremo sul do Brasil.',
   'musica', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Sul', 'RS', false, now()),

  ('b0000005-0000-0000-0000-000000000007', 'Toada de Boi',
   'A toada e o genero musical que embala as apresentacoes do Bumba Meu Boi no Maranhao, cantada em coro pelos brincantes ao som de zabumbas, matracas e pandeiroes. As letras contam a historia da morte e ressurreicao do boi, alem de homenagear santos, personagens e comunidades locais. Cada sotaque maranhense possui toadas com melodias e instrumentacoes proprias, compostas especialmente para a temporada junina. As toadas sao disputadas e celebradas em concursos que reunem milhares de pessoas em Sao Luis, consolidando a musica como elemento central da identidade cultural maranhense.',
   'musica', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Nordeste', 'MA', true, now()),

  ('b0000005-0000-0000-0000-000000000008', 'Coco de Roda',
   'O coco de roda e uma manifestacao musical e de danca popular do Nordeste, muito presente na Paraiba, formada por uma roda de participantes que cantam em resposta a um puxador principal, acompanhados por palmas e ganza. Com raizes indigenas e africanas, o coco costumava ser dancado apos o trabalho de descascar o coco de baba nos engenhos, dando origem ao nome do genero. Os versos, geralmente improvisados, tratam do cotidiano, do amor e de temas sociais, sendo cantados em festas populares, quermesses e celebracoes juninas por todo o litoral e interior paraibano.',
   'musica', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Nordeste', 'PB', false, now()),

  ('b0000005-0000-0000-0000-000000000009', 'Boi-Bumba de Parintins',
   'O boi-bumba de Parintins e uma das maiores festas populares do Brasil, realizada anualmente na ilha de Parintins, no Amazonas, reunindo os bois rivais Garantido e Caprichoso em um espetaculo grandioso de musica, danca e alegorias. As toadas de boi-bumba amazonense misturam ritmos indigenas, batuques afro-brasileiros e elementos eletronicos modernos, criando uma sonoridade unica que anima o publico no Bumbodromo. A disputa entre os dois bois mobiliza a cidade inteira durante meses de preparacao, sendo reconhecida como uma das maiores manifestacoes culturais da Amazonia brasileira.',
   'musica', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Norte', 'AM', true, now()),

  ('b0000005-0000-0000-0000-000000000010', 'Fandango Caicara',
   'O fandango caicara e uma tradicao musical e de danca das comunidades litoraneas de Santa Catarina e do sul do Brasil, tocado com viola, rabeca e adufo, instrumentos que acompanham os versos cantados em festas comunitarias conhecidas como bailes de fandango. As dancarinas, chamadas de dancadeiras, se apresentam com sapateados sincronizados que marcam o ritmo forte da musica. Ligado as comunidades de pescadores e agricultores caicaras, o fandango reflete a heranca cultural europeia misturada as tradicoes locais, sendo preservado por grupos de tradicao em varias cidades catarinenses.',
   'musica', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Sul', 'SC', false, now())
on conflict (id) do nothing;

-- ----------------------------------------------------------------------------
-- Categorias associadas (tema + formato, quando aplicavel)
-- ----------------------------------------------------------------------------
insert into public.content_categories (content_id, category_id)
select c.id, cat.id
from public.contents c
join public.categories cat on (
  (c.tipo = 'poema'   and cat.slug = 'folclore') or
  (c.tipo = 'lenda'   and cat.slug in ('folclore', 'lendas')) or
  (c.tipo = 'texto'   and cat.slug = 'costumes') or
  (c.tipo = 'receita' and cat.slug in ('gastronomica', 'receitas')) or
  (c.tipo = 'musica'  and cat.slug in ('costumes', 'musica'))
)
where c.id::text like 'b0000%'
on conflict do nothing;
