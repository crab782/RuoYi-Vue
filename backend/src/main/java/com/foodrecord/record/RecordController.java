package com.foodrecord.record;

import com.foodrecord.auth.JwtAuthInterceptor;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestAttribute;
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
    public List<RecordResponse> list(
            @RequestAttribute(JwtAuthInterceptor.USER_ID_ATTRIBUTE) Long userId
    ) {
        return recordService.list(userId);
    }

    @GetMapping("/{id}")
    public RecordResponse get(
            @RequestAttribute(JwtAuthInterceptor.USER_ID_ATTRIBUTE) Long userId,
            @PathVariable("id") Long id
    ) {
        return recordService.get(userId, id);
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public RecordResponse create(
            @RequestAttribute(JwtAuthInterceptor.USER_ID_ATTRIBUTE) Long userId,
            @Valid @RequestBody RecordRequest request
    ) {
        return recordService.create(userId, request);
    }

    @PostMapping("/batch")
    @ResponseStatus(HttpStatus.CREATED)
    public List<RecordResponse> createBatch(
            @RequestAttribute(JwtAuthInterceptor.USER_ID_ATTRIBUTE) Long userId,
            @Valid @RequestBody List<@Valid RecordRequest> requests
    ) {
        return recordService.createBatch(userId, requests);
    }

    @PutMapping("/{id}")
    public RecordResponse update(
            @RequestAttribute(JwtAuthInterceptor.USER_ID_ATTRIBUTE) Long userId,
            @PathVariable("id") Long id,
            @Valid @RequestBody RecordRequest request
    ) {
        return recordService.update(userId, id, request);
    }
}
