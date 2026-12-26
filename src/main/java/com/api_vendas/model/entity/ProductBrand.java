package com.api_vendas.model.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "product_brand")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(of = "id")
public class ProductBrand {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "description", nullable = false, length = 120)
    private String description;
}
