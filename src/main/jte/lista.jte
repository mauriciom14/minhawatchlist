@import com.example.minhawatchlist.Filme
@import java.time.format.DateTimeFormatter
@param java.util.List<Filme> filmes

@template.layouts.base(
titulo = "Minha Lista",
conteudo = @`
    <div class="titulo-pagina">
        <div>
            <h1>Minha Lista</h1>
            <p>Filmes e séries que você pretende assistir.</p>
        </div>

        <a href="/filmes/novo" class="botao">
            + Adicionar título
        </a>
    </div>

    @if (filmes.isEmpty())

        <div class="vazio">
            <h2>Nenhum título cadastrado!</h2>
            <p>Adicione filmes ou séries para começar sua lista.</p>

            <a href="/filmes/novo" class="botao">
                Adicionar primeiro título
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
                    <th>Plataforma</th>
                    <th>Data prevista</th>
                    <th>Ação</th>
                </tr>
                </thead>

                <tbody>
                @for (Filme f : filmes)

                    <tr>
                        <td class="nome-filme">
                            ${f.getNome()}
                        </td>

                        <td>${f.getTipo()}</td>

                        <td>${f.getGenero()}</td>

                        <td>${f.getPlataforma()}</td>

                        <td>
                            @if (f.getDataPrevista() != null)
                                ${f.getDataPrevista().format(
                                            DateTimeFormatter.ofPattern("dd/MM/yyyy")
                                        )}
                            @else
                                Não definida
                            @endif
                        </td>

                        <td>
                            <form method="post"
                                  action="/assistidos"
                                  class="form-assistido">

                                <input type="hidden"
                                       name="nome"
                                       value="${f.getNome()}">

                                <select name="nota"
                                        class="nota-select">

                                    <option value="5">★★★★★</option>
                                    <option value="4">★★★★☆</option>
                                    <option value="3">★★★☆☆</option>
                                    <option value="2">★★☆☆☆</option>
                                    <option value="1">★☆☆☆☆</option>

                                </select>

                                <button type="submit"
                                        class="botao-pequeno">
                                    Assisti!
                                </button>
                            </form>
                        </td>
                    </tr>

                @endfor
                </tbody>
            </table>
        </div>

    @endif
`
)