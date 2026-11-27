-- Executar apenas no projeto Pages of You Fase 2 (zpiundmxjmxmqeqgujuj).
-- Indicar abaixo o email da conta proprietária em Authentication > Users.
-- A importação preserva livros já existentes.
do $seed$
declare
  owner_email constant text := 'SUBSTITUIR_PELO_TEU_EMAIL';
  owner uuid;
  books jsonb := $books$
[
  {
    "id": "marta",
    "code": "POY-DEMO-MARTA",
    "name": "Marta Vieira",
    "subtitle": "O jardim à janela",
    "category": "Família",
    "visibility": "public",
    "color": "#6d795e",
    "spine": {
      "format": "classic",
      "background": "#6d795e",
      "patternColor": "#f7eed5",
      "color": "#fff8e8"
    },
    "memories": [],
    "coverDesign": {
      "background": "#6d795e",
      "elements": [
        {
          "id": "cover-title",
          "type": "text",
          "text": "Marta Vieira",
          "x": 55,
          "y": 65,
          "width": 490,
          "height": 180,
          "rotation": 0,
          "color": "#ffffff",
          "fontSize": 48,
          "font": "sans",
          "align": "left"
        }
      ]
    },
    "pages": [
      {
        "background": "#fffdf6",
        "elements": [
          {
            "id": "page-text-1",
            "type": "text",
            "text": "O vaso azul\n\nA minha avó Marta semeava manjericão num vaso azul que tinha uma racha. Dizia que era por ali que a água em excesso encontrava saída. Na primeira primavera em que vivi sozinha, deixou-me o vaso no parapeito, com um papel a dizer «rega quando a terra pedir».\n\nLia · neta",
            "x": 55,
            "y": 65,
            "width": 490,
            "height": 650,
            "rotation": 0,
            "color": "#333333",
            "fontSize": 25,
            "font": "serif",
            "align": "left"
          }
        ]
      },
      {
        "background": "#fffdf6",
        "elements": [
          {
            "id": "page-text-2",
            "type": "text",
            "text": "A primeira colheita\n\nQuando os tomates amadureceram, só havia três. Ela cortou-os em fatias finas e chamou os vizinhos para provar. Ainda hoje faço a salada como aprendi naquela tarde, com pão ao lado para aproveitar o molho.\n\nEva · filha",
            "x": 55,
            "y": 65,
            "width": 490,
            "height": 650,
            "rotation": 0,
            "color": "#333333",
            "fontSize": 25,
            "font": "serif",
            "align": "left"
          }
        ]
      }
    ]
  },
  {
    "id": "beatriz",
    "code": "POY-DEMO-BEATRIZ",
    "name": "Beatriz Vale",
    "subtitle": "À mesa, lugar para mais um",
    "category": "Comunidade",
    "visibility": "public",
    "color": "#28493b",
    "spine": {
      "format": "gold-frame",
      "background": "#18392e",
      "patternColor": "#476454",
      "color": "#f7eed5"
    },
    "memories": [],
    "coverDesign": {
      "background": "#28493b",
      "elements": [
        {
          "id": "cover-title",
          "type": "text",
          "text": "Beatriz Vale",
          "x": 55,
          "y": 65,
          "width": 490,
          "height": 180,
          "rotation": 0,
          "color": "#ffffff",
          "fontSize": 48,
          "font": "sans",
          "align": "left"
        }
      ]
    },
    "pages": [
      {
        "background": "#fffdf6",
        "elements": [
          {
            "id": "page-text-1",
            "type": "text",
            "text": "O pano aos quadrados\n\nNas festas da rua, a Beatriz estendia um pano aos quadrados sobre duas mesas desiguais. Punha as travessas onde a madeira era mais firme e guardava a ponta para os vizinhos que chegavam tarde do trabalho.\n\nRaquel · vizinha",
            "x": 55,
            "y": 65,
            "width": 490,
            "height": 650,
            "rotation": 0,
            "color": "#333333",
            "fontSize": 25,
            "font": "serif",
            "align": "left"
          }
        ]
      },
      {
        "background": "#fffdf6",
        "elements": [
          {
            "id": "page-text-2",
            "type": "text",
            "text": "A receita no verso\n\nPedi-lhe a receita do bolo de laranja. Escreveu-a no verso de uma lista de compras e acrescentou «leva uma fatia à D. Alice». Ainda uso esse papel, manchado de sumo num canto.\n\nDinis · vizinho",
            "x": 55,
            "y": 65,
            "width": 490,
            "height": 650,
            "rotation": 0,
            "color": "#333333",
            "fontSize": 25,
            "font": "serif",
            "align": "left"
          }
        ]
      }
    ]
  },
  {
    "id": "rui",
    "code": "POY-DEMO-RUI",
    "name": "Rui Matos",
    "subtitle": "A cidade a acordar",
    "category": "Amigos",
    "visibility": "public",
    "color": "#4f7569",
    "spine": {
      "format": "ochre-bands",
      "background": "#71998c",
      "patternColor": "#a5beb0",
      "color": "#18392e"
    },
    "memories": [],
    "coverDesign": {
      "background": "#4f7569",
      "elements": [
        {
          "id": "cover-title",
          "type": "text",
          "text": "Rui Matos",
          "x": 55,
          "y": 65,
          "width": 490,
          "height": 180,
          "rotation": 0,
          "color": "#ffffff",
          "fontSize": 48,
          "font": "sans",
          "align": "left"
        }
      ]
    },
    "pages": [
      {
        "background": "#fffdf6",
        "elements": [
          {
            "id": "page-text-1",
            "type": "text",
            "text": "O primeiro elétrico\n\nO Rui e eu saíamos cedo com a máquina fotográfica partilhada. No primeiro elétrico do dia, sentávamo-nos junto à janela e escolhíamos o sítio onde descer pela luz que entrava na rua.\n\nDaniel · amigo",
            "x": 55,
            "y": 65,
            "width": 490,
            "height": 650,
            "rotation": 0,
            "color": "#333333",
            "fontSize": 25,
            "font": "serif",
            "align": "left"
          }
        ]
      },
      {
        "background": "#fffdf6",
        "elements": [
          {
            "id": "page-text-2",
            "type": "text",
            "text": "Um rolo por revelar\n\nEncontrámos no bolso do casaco um rolo que julgávamos perdido. A fotografia mais nítida era a de uma pastelaria ainda fechada. No vidro via-se o nosso reflexo, os dois a segurar a mesma máquina.\n\nIrene · amiga",
            "x": 55,
            "y": 65,
            "width": 490,
            "height": 650,
            "rotation": 0,
            "color": "#333333",
            "fontSize": 25,
            "font": "serif",
            "align": "left"
          }
        ]
      }
    ]
  },
  {
    "id": "helena",
    "code": "POY-DEMO-HELENA",
    "name": "Helena Figueira",
    "subtitle": "Cartas para dias de chuva",
    "category": "Família",
    "visibility": "public",
    "color": "#e6ac50",
    "coverInk": "#173b2d",
    "spine": {
      "format": "bands",
      "background": "#e6ac50",
      "patternColor": "#fff0cd",
      "color": "#18392e"
    },
    "memories": [],
    "coverDesign": {
      "background": "#e6ac50",
      "elements": [
        {
          "id": "cover-title",
          "type": "text",
          "text": "Helena Figueira",
          "x": 55,
          "y": 65,
          "width": 490,
          "height": 180,
          "rotation": 0,
          "color": "#173b2d",
          "fontSize": 48,
          "font": "sans",
          "align": "left"
        }
      ]
    },
    "pages": [
      {
        "background": "#fffdf6",
        "elements": [
          {
            "id": "page-text-1",
            "type": "text",
            "text": "O envelope amarelo\n\nA tia Helena passou uns meses a trabalhar longe. Todos os meses chegava um envelope amarelo com uma história e um desenho. Num deles, enviou o mapa de um caminho que me havia de mostrar quando voltasse.\n\nLeonor · sobrinha",
            "x": 55,
            "y": 65,
            "width": 490,
            "height": 650,
            "rotation": 0,
            "color": "#333333",
            "fontSize": 25,
            "font": "serif",
            "align": "left"
          }
        ]
      },
      {
        "background": "#fffdf6",
        "elements": [
          {
            "id": "page-text-2",
            "type": "text",
            "text": "Debaixo da ponte\n\nQuando finalmente fizemos o passeio do mapa, choveu tanto que parámos debaixo da ponte. A Helena tirou dois bolos de arroz da mala. Tinha previsto a paragem desde o dia em que desenhou o caminho.\n\nLeonor · sobrinha",
            "x": 55,
            "y": 65,
            "width": 490,
            "height": 650,
            "rotation": 0,
            "color": "#333333",
            "fontSize": 25,
            "font": "serif",
            "align": "left"
          }
        ]
      }
    ]
  },
  {
    "id": "joana",
    "code": "POY-DEMO-JOANA",
    "name": "Joana Lemos",
    "subtitle": "Pequenas coisas que duram",
    "category": "Amigos",
    "visibility": "public",
    "color": "#858b50",
    "spine": {
      "format": "classic",
      "background": "#909653",
      "patternColor": "#e5dcb8",
      "color": "#fff8e8"
    },
    "memories": [],
    "coverDesign": {
      "background": "#858b50",
      "elements": [
        {
          "id": "cover-title",
          "type": "text",
          "text": "Joana Lemos",
          "x": 55,
          "y": 65,
          "width": 490,
          "height": 180,
          "rotation": 0,
          "color": "#ffffff",
          "fontSize": 48,
          "font": "sans",
          "align": "left"
        }
      ]
    },
    "pages": [
      {
        "background": "#fffdf6",
        "elements": [
          {
            "id": "page-text-1",
            "type": "text",
            "text": "A caixa de botões\n\nA Joana guardava os botões soltos numa caixa de bolachas. Numa tarde de inverno, aproveitámos os azuis para compor a cauda de um pássaro num pedaço de tecido.\n\nMariana · amiga",
            "x": 55,
            "y": 65,
            "width": 490,
            "height": 650,
            "rotation": 0,
            "color": "#333333",
            "fontSize": 25,
            "font": "serif",
            "align": "left"
          }
        ]
      },
      {
        "background": "#fffdf6",
        "elements": [
          {
            "id": "page-text-2",
            "type": "text",
            "text": "O remendo visível\n\nQuando rasguei o casaco, ela coseu por cima um pedaço de pano verde. Ofereceu-se para o trocar por um da mesma cor. Fiquei com o verde. Agora reconheço logo o meu casaco no bengaleiro.\n\nTiago · amigo",
            "x": 55,
            "y": 65,
            "width": 490,
            "height": 650,
            "rotation": 0,
            "color": "#333333",
            "fontSize": 25,
            "font": "serif",
            "align": "left"
          }
        ]
      }
    ]
  },
  {
    "id": "paulo",
    "code": "POY-DEMO-PAULO",
    "name": "Paulo Neves",
    "subtitle": "O que a maré traz",
    "category": "Família",
    "visibility": "public",
    "color": "#ead3b3",
    "coverInk": "#173b2d",
    "spine": {
      "format": "plain",
      "background": "#ead3b3",
      "color": "#173b2d"
    },
    "memories": [],
    "coverDesign": {
      "background": "#ead3b3",
      "elements": [
        {
          "id": "cover-title",
          "type": "text",
          "text": "Paulo Neves",
          "x": 55,
          "y": 65,
          "width": 490,
          "height": 180,
          "rotation": 0,
          "color": "#173b2d",
          "fontSize": 48,
          "font": "sans",
          "align": "left"
        }
      ]
    },
    "pages": [
      {
        "background": "#fffdf6",
        "elements": [
          {
            "id": "page-text-1",
            "type": "text",
            "text": "O caderno das marés\n\nO meu pai anotava a hora da maré baixa num caderno estreito, ao lado dos recados de casa. Aos domingos íamos ver se as poças já tinham voltado a aparecer entre as rochas.\n\nTeresa · filha",
            "x": 55,
            "y": 65,
            "width": 490,
            "height": 650,
            "rotation": 0,
            "color": "#333333",
            "fontSize": 25,
            "font": "serif",
            "align": "left"
          }
        ]
      },
      {
        "background": "#fffdf6",
        "elements": [
          {
            "id": "page-text-2",
            "type": "text",
            "text": "Um barco de papel\n\nDobrava barcos de papel com os talões do café. Um dia fizemos um tão pequeno que coube na palma da mão. Guardei-o no caderno em vez de o lançar à água.\n\nTeresa · filha",
            "x": 55,
            "y": 65,
            "width": 490,
            "height": 650,
            "rotation": 0,
            "color": "#333333",
            "fontSize": 25,
            "font": "serif",
            "align": "left"
          }
        ]
      }
    ]
  },
  {
    "id": "ines",
    "code": "POY-DEMO-INES",
    "name": "Inês Duarte",
    "subtitle": "A rua onde aprendemos a ouvir",
    "category": "Comunidade",
    "visibility": "public",
    "color": "#204637",
    "spine": {
      "format": "label",
      "background": "#18392e",
      "patternColor": "#476454",
      "color": "#f7eed5"
    },
    "memories": [],
    "coverDesign": {
      "background": "#204637",
      "elements": [
        {
          "id": "cover-title",
          "type": "text",
          "text": "Inês Duarte",
          "x": 55,
          "y": 65,
          "width": 490,
          "height": 180,
          "rotation": 0,
          "color": "#ffffff",
          "fontSize": 48,
          "font": "sans",
          "align": "left"
        }
      ]
    },
    "pages": [
      {
        "background": "#fffdf6",
        "elements": [
          {
            "id": "page-text-1",
            "type": "text",
            "text": "A janela do ensaio\n\nA Inês abria a janela da associação antes de cada ensaio. Um rapaz que ouvia da rua acabou por bater à porta e perguntar se podia aprender a tocar. Na semana seguinte já tinha uma cadeira no círculo.\n\nSalomé · colega do coro",
            "x": 55,
            "y": 65,
            "width": 490,
            "height": 650,
            "rotation": 0,
            "color": "#333333",
            "fontSize": 25,
            "font": "serif",
            "align": "left"
          }
        ]
      },
      {
        "background": "#fffdf6",
        "elements": [
          {
            "id": "page-text-2",
            "type": "text",
            "text": "O silêncio antes da canção\n\nNa primeira apresentação perdemos a entrada. A Inês respirou fundo, levantou a mão e esperou que toda a sala se calasse. Recomeçámos juntos, sem ninguém precisar de contar em voz alta.\n\nPedro · colega do coro",
            "x": 55,
            "y": 65,
            "width": 490,
            "height": 650,
            "rotation": 0,
            "color": "#333333",
            "fontSize": 25,
            "font": "serif",
            "align": "left"
          }
        ]
      }
    ]
  }
]
$books$::jsonb;
begin
  if (select count(*) from auth.users
      where lower(email) = lower(trim(owner_email)) and email_confirmed_at is not null) <> 1 then
    raise exception 'Indique no ficheiro o email de uma conta confirmada do projeto da fase 2.';
  end if;

  select id into strict owner from auth.users
    where lower(email) = lower(trim(owner_email)) and email_confirmed_at is not null;

  insert into public.poy_books (id, owner_id, visibility, data)
    select book->>'id', owner, book->>'visibility', book || jsonb_build_object('ownerId', owner)
    from jsonb_array_elements(books) as examples(book)
    on conflict (id) do nothing;
end;
$seed$;
