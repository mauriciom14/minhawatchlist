@import com.example.minhawatchlist.Filme
@import java.time.format.DateTimeFormatter
@param java.util.List<Filme> assistidos

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Já Assisti | Minha Watchlist</title>
    <link rel="stylesheet" href="/style.css">
</head>
<body>

@template.componentes.navegacao()

<main class="container">

    <div class="titulo-pagina">
        <div>
            <h1>Já Assisti</h1>
            <p>Seu histórico de filmes e séries concluídos.</p>
        </div>
    </div>

    @if (assistidos.isEmpty())

        <div class="vazio">
            <h2>Seu histórico está vazio!</h2>
            <p>Quando assistir algum título, ele aparecerá aqui.</p>

            <a href="/filmes" class="botao">
                Ver minha lista
            </a>
        </div>

    @else

        <div class="tabela-container">

            <table>
                <thead>
                <tr>
                    <th>Nome</th>
                    <th>Tipo</th>
                    <th>Gênero</th>
                    <th>Nota</th>
                    <th>Assistido em</th>
                </tr>
                </thead>

                <tbody>

                @for (Filme f : assistidos)

                    <tr>
                        <td class="nome-filme">
                            ${f.getNome()}
                        </td>

                        <td>${f.getTipo()}</td>

                        <td>${f.getGenero()}</td>

                        <td class="estrelas">
                            @for (int i = 1; i <= 5; i++)
                                @if (i <= f.getNota())
                                    ★
                                @else
                                    ☆
                                @endif
                            @endfor
                        </td>

                        <td>
                            @if (f.getDataAssistido() != null)
                                ${f.getDataAssistido().format(
                                            DateTimeFormatter.ofPattern("dd/MM/yyyy")
                                        )}
                            @else
                                —
                            @endif
                        </td>
                    </tr>

                @endfor

                </tbody>
            </table>

        </div>

    @endif

</main>

<footer>
    <p>Minha Watchlist — Organize suas maratonas</p>
</footer>

</body>
</html>