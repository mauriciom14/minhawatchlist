@import gg.jte.Content
@param String titulo
@param Content conteudo

<!DOCTYPE html>
<html lang="pt-br">

<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>${titulo} | Minha Watchlist</title>

    <link rel="stylesheet" href="/style.css">
</head>

<body>

@template.componentes.navegacao()

<main class="container">
    ${conteudo}
</main>

<footer>
    <p>🎬 Minha Watchlist — Organize suas maratonas</p>
</footer>

</body>
</html>