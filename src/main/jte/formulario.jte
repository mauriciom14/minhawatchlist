<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Adicionar Título</title>
    <link rel="stylesheet" href="/style.css">
</head>
<body>

@template.componentes.navegacao()

<main class="container">

    <section class="formulario-container">

        <h1>🎬 Novo título</h1>
        <p>Adicione um filme ou série à sua lista.</p>

        <form method="post" action="/filmes">

            <label for="nome">Nome *</label>
            <input
                    type="text"
                    id="nome"
                    name="nome"
                    placeholder="Ex: Stranger Things"
                    required
            >

            <label>Tipo</label>

            <div class="radio-grupo">
                <label>
                    <input type="radio" name="tipo"
                           value="Filme" checked>
                    Filme
                </label>

                <label>
                    <input type="radio" name="tipo"
                           value="Série">
                    Série
                </label>
            </div>

            <label for="genero">Gênero</label>
            <select id="genero" name="genero">
                <option value="Ação">Ação</option>
                <option value="Comédia">Comédia</option>
                <option value="Terror">Terror</option>
                <option value="Animação">Animação</option>
                <option value="Ficção">Ficção</option>
                <option value="Drama">Drama</option>
                <option value="Aventura">Aventura</option>
                <option value="Romance">Romance</option>
            </select>

            <label for="plataforma">Plataforma</label>
            <select id="plataforma" name="plataforma">
                <option value="Netflix">Netflix</option>
                <option value="Disney+">Disney+</option>
                <option value="Max">Max</option>
                <option value="Prime Video">Prime Video</option>
                <option value="Cinema">Cinema</option>
                <option value="Outro">Outro</option>
            </select>

            <label for="dataPrevista">Quando vou assistir?</label>
            <input
                    type="date"
                    id="dataPrevista"
                    name="dataPrevista"
            >

            <div class="form-botoes">
                <button type="submit" class="botao">
                    Salvar título
                </button>

                <a href="/filmes" class="botao-secundario">
                    Cancelar
                </a>
            </div>

        </form>

    </section>

</main>

<footer>
    <p>🎬 Minha Watchlist</p>
</footer>

</body>
</html>