package org.example.ecommerce_1.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.hibernate.annotations.ColumnDefault;
import org.hibernate.annotations.OnDelete;
import org.hibernate.annotations.OnDeleteAction;

import java.time.Instant;

@Getter
@Setter
@Entity
@Table(name = "payments")
@NoArgsConstructor
@AllArgsConstructor
public class Payment {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id", nullable = false)
    private Long id;

    @NotNull
    @OneToOne(fetch = FetchType.LAZY, optional = false)
    @OnDelete(action = OnDeleteAction.CASCADE)
    @JoinColumn(name = "order_id", nullable = false)
    private Order order;

    @Size(max = 50)
    @NotNull
    @Column(name = "method", nullable = false, length = 50)
    private String method;

    @Size(max = 30)
    @NotNull
    @ColumnDefault("'INIT'")
    @Column(name = "status", nullable = false, length = 30)
    private String status;

    @Size(max = 150)
    @Column(name = "transaction_id", length = 150)
    private String transactionId;

    @Column(name = "paid_at")
    private Instant paidAt;


}