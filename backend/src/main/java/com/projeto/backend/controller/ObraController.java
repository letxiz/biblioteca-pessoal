package com.projeto.backend.controller;

import com.projeto.backend.model.Obra;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.CrossOrigin;

import java.util.List;
import java.util.ArrayList;

@CrossOrigin(origins = "*")
@RestController
public class ObraController {

    private List<Obra> obras = new ArrayList<>();

    @GetMapping("/obras")
    public List<Obra> listarObras() {
        return obras;
    }

    @PostMapping("/obras")
    public Obra adicionarObra(@RequestBody Obra obra) {
        obras.add(obra);
        return obra;
    }
}