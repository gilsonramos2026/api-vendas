package com.api_vendas.model.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "legal_person")
@PrimaryKeyJoinColumn(name = "id")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class LegalPerson extends Person {

    @Column(nullable = false, unique = true, length = 18)
    private String cnpj;

    @Column(name = "state_registration", length = 40)
    private String stateRegistration;

    @Column(name = "municipal_registration", length = 40)
    private String municipalRegistration;

    @Column(name = "trade_name", length = 150)
    private String tradeName;

    @Column(name = "legal_name", nullable = false, length = 150)
    private String legalName;

    @Column(length = 80)
    private String category;
}
