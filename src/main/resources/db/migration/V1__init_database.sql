-- =========================
-- 1. USERS & ROLES
-- =========================

create table roles (
                       id bigserial primary key,
                       name varchar(50) not null unique
);

create table users (
                       id bigserial primary key,
                       email varchar(150) not null unique,
                       password varchar(255) not null,
                       full_name varchar(150),
                       status varchar(30) not null default 'ACTIVE',
                       created_at timestamp not null default now(),
                       updated_at timestamp
);

create table user_roles (
                            user_id bigint not null,
                            role_id bigint not null,
                            primary key (user_id, role_id),
                            constraint fk_user_roles_user
                                foreign key (user_id) references users(id) on delete cascade,
                            constraint fk_user_roles_role
                                foreign key (role_id) references roles(id) on delete cascade
);

-- =========================
-- 2. CATEGORY & PRODUCT
-- =========================

create table categories (
                            id bigserial primary key,
                            name varchar(150) not null,
                            description text,
                            created_at timestamp not null default now()
);

create table products (
                          id bigserial primary key,
                          name varchar(200) not null,
                          description text,
                          price numeric(15,2) not null,
                          stock integer not null default 0,
                          status varchar(30) not null default 'ACTIVE',
                          category_id bigint,
                          created_at timestamp not null default now(),
                          updated_at timestamp,
                          constraint fk_product_category
                              foreign key (category_id) references categories(id)
);

create index idx_product_category on products(category_id);
create index idx_product_status on products(status);

-- =========================
-- 3. CART
-- =========================

create table carts (
                       id bigserial primary key,
                       user_id bigint not null unique,
                       created_at timestamp not null default now(),
                       updated_at timestamp,
                       constraint fk_cart_user
                           foreign key (user_id) references users(id) on delete cascade
);

create table cart_items (
                            id bigserial primary key,
                            cart_id bigint not null,
                            product_id bigint not null,
                            quantity integer not null,
                            constraint fk_cart_item_cart
                                foreign key (cart_id) references carts(id) on delete cascade,
                            constraint fk_cart_item_product
                                foreign key (product_id) references products(id),
                            constraint uq_cart_product unique (cart_id, product_id)
);

-- =========================
-- 4. ORDERS
-- =========================

create table orders (
                        id bigserial primary key,
                        user_id bigint not null,
                        total_amount numeric(15,2) not null,
                        status varchar(30) not null default 'PENDING',
                        created_at timestamp not null default now(),
                        updated_at timestamp,
                        constraint fk_order_user
                            foreign key (user_id) references users(id)
);

create index idx_order_user on orders(user_id);
create index idx_order_status on orders(status);

create table order_items (
                             id bigserial primary key,
                             order_id bigint not null,
                             product_id bigint not null,
                             product_name varchar(200) not null,
                             price numeric(15,2) not null,
                             quantity integer not null,
                             constraint fk_order_item_order
                                 foreign key (order_id) references orders(id) on delete cascade,
                             constraint fk_order_item_product
                                 foreign key (product_id) references products(id)
);

-- =========================
-- 5. PAYMENT
-- =========================

create table payments (
                          id bigserial primary key,
                          order_id bigint not null unique,
                          method varchar(50) not null,
                          status varchar(30) not null default 'INIT',
                          transaction_id varchar(150),
                          paid_at timestamp,
                          constraint fk_payment_order
                              foreign key (order_id) references orders(id) on delete cascade
);

-- =========================
-- 6. SEED DATA (OPTIONAL)
-- =========================

insert into roles(name) values ('ROLE_USER');
insert into roles(name) values ('ROLE_ADMIN');