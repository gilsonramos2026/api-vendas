package com.api_vendas.model.entity;

import com.api_vendas.model.enums.InvoiceType;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "sales_invoice")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(of = "id")
public class SalesInvoice {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "number", length = 50)
    private String number;

    @Column(name = "series", length = 20)
    private String series;

    @Enumerated(EnumType.STRING)
    @Column(name = "type", length = 30)
    private InvoiceType type;

    @Column(name = "xml", columnDefinition = "TEXT")
    private String xml;

    @Column(name = "pdf", columnDefinition = "TEXT")
    private String pdf;

    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "online_store_order_id", unique = true)
    private OnlineStoreOrder onlineStoreOrder;
}
