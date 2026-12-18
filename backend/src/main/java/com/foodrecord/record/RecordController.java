package com.foodrecord.record;

import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/records")
public class RecordController {

    private final RecordService recordService;

    public RecordController(RecordService recordService) {
        this.recordService = recordService;
    }

    @GetMapping
    public List<RecordResponse> list() {
        return recordService.list();
    }

    @GetMapping("/{id}")
    public RecordResponse get(@PathVariable("id") Long id) {
        return recordService.get(id);
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public RecordResponse create(@Valid @RequestBody RecordRequest request) {
        return recordService.create(request);
    }

    @PostMapping("/batch")
    @ResponseStatus(HttpStatus.CREATED)
    public List<RecordResponse> createBatch(@Valid @RequestBody List<@Valid RecordRequest> requests) {
        return recordService.createBatch(requests);
    }

    @PutMapping("/{id}")
    public RecordResponse update(@PathVariable("id") Long id, @Valid @RequestBody RecordRequest request) {
        return recordService.update(id, request);
    }
}
