@import com.example.minhawatchlist.Filme
@param int total

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Minha Watchlist</title>
    <link rel="stylesheet" href="/style.css">
</head>
<body>

@template.componentes.navegacao()

<main class="container">

    <section class="hero">
        <div class="hero-texto">
            <span class="etiqueta">SUA PRÓXIMA MARATONA</span>

            <h1>Bem-vindo(a) à sua Watchlist!</h1>

            <p>
                Organize seus filmes e séries favoritos.
                Escolha o que assistir e acompanhe tudo
                em um só lugar.
            </p>

            <div class="contador">
                👀 Você tem <strong>${total}</strong>
                títulos para assistir.
            </div>

            <a href="/filmes/novo" class="botao">
                + Adicionar título
            </a>
        </div>

        <div class="hero-imagem">
            <div class="poster">
                🍿
                <h2>WATCHLIST</h2>
                <p>Seu próximo favorito</p>
            </div>
        </div>
    </section>

    <section class="atalhos">

        <a href="/filmes" class="card">
            <span class="card-icon">📋</span>
            <h2>Minha Lista</h2>
            <p>Veja tudo o que você pretende assistir.</p>
        </a>

        <a href="/filmes/novo" class="card">
            <span class="card-icon">➕</span>
            <h2>Adicionar Título</h2>
            <p>Cadastre um novo filme ou série.</p>
        </a>

        <a href="/assistidos" class="card">
            <span class="card-icon">✅</span>
            <h2>Já Assisti</h2>
            <p>Confira seus títulos concluídos.</p>
        </a>

    </section>

</main>

<footer>
    <p>🎬 Minha Watchlist — Organize suas maratonas</p>
</footer>

</body>
</html>