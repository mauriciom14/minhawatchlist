package com.example.minhawatchlist;

import com.example.minhawatchlist.Filme;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

@Controller
public class WatchlistController {

    private final List<Filme> filmes = new ArrayList<>();
    private final List<Filme> assistidos = new ArrayList<>();

    public WatchlistController() {

        filmes.add(new Filme(
                "Stranger Things", "Série", "Ficção",
                "Netflix", LocalDate.of(2026, 11, 12)));

        filmes.add(new Filme(
                "Divertida Mente 2", "Filme", "Animação",
                "Disney+", LocalDate.of(2026, 11, 15)));

        filmes.add(new Filme(
                "Wandinha", "Série", "Comédia",
                "Netflix", LocalDate.of(2026, 11, 20)));

        filmes.add(new Filme(
                "Homem-Aranha: Através do Aranhaverso",
                "Filme", "Ação", "Max",
                LocalDate.of(2026, 11, 28)));

        Filme round6 = new Filme(
                "Round 6", "Série", "Drama",
                "Netflix", null);
        round6.setNota(5);
        round6.setDataAssistido(LocalDate.of(2026, 10, 2));

        Filme barbie = new Filme(
                "Barbie", "Filme", "Comédia",
                "Max", null);
        barbie.setNota(4);
        barbie.setDataAssistido(LocalDate.of(2026, 10, 18));

        Filme onePiece = new Filme(
                "One Piece", "Série", "Aventura",
                "Netflix", null);
        onePiece.setNota(5);
        onePiece.setDataAssistido(LocalDate.of(2026, 10, 25));

        assistidos.add(round6);
        assistidos.add(barbie);
        assistidos.add(onePiece);
    }

    // Página inicial
    @GetMapping("/")
    public String inicio(Model model) {
        model.addAttribute("total", filmes.size());
        return "index";
    }

    // Formulário
    @GetMapping("/filmes/novo")
    public String novo() {
        return "formulario";
    }

    // Salvar título
    @PostMapping("/filmes")
    public String adicionar(@ModelAttribute Filme filme) {
        filmes.add(filme);
        return "redirect:/filmes";
    }

    // Minha lista
    @GetMapping("/filmes")
    public String listar(Model model) {
        model.addAttribute("filmes", filmes);
        return "lista";
    }

    // Marcar como assistido
    @PostMapping("/assistidos")
    public String marcarAssistido(
            @RequestParam String nome,
            @RequestParam int nota) {

        for (com.example.minhawatchlist.Filme filme : filmes) {
            if (filme.getNome().equals(nome)) {

                filme.setNota(nota);
                filme.setDataAssistido(LocalDate.now());

                assistidos.add(filme);
                filmes.remove(filme);
                break;
            }
        }

        return "redirect:/assistidos";
    }

    // Página de assistidos
    @GetMapping("/assistidos")
    public String listarAssistidos(Model model) {
        model.addAttribute("assistidos", assistidos);
        return "assistidos";
    }
}