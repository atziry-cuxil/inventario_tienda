create table productos (
	producto_id serial primary key,
	codigo varchar(20) not null unique,
	nombre varchar(100) not null,
	description text,
	categoria varchar(50) not null,
	marca varchar(50) not null,
	precio numeric(10,2) not null check (precio > 0),
	stock integer not null check (stock >= 0),
	estado boolean not null default true,
	create_at timestamp not null default current_timestamp
);

