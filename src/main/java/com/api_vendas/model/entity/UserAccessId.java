package com.api_vendas.model.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;

import java.io.Serializable;

@Embeddable
public record UserAccessId(
        @Column(name = "user_id") Long userId,
        @Column(name = "access_id") Long accessId
) implements Serializable {}

