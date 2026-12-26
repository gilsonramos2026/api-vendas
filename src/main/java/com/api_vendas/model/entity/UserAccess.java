package com.api_vendas.model.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "user_access")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(of = "id")
public class UserAccess {

    @EmbeddedId
    private UserAccessId id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @MapsId("userId")
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @MapsId("accessId")
    @JoinColumn(name = "access_id", nullable = false)
    private Access access;
}

