
-- Creacion bases de datos 
-- grupo 4
-- U central

-- 1. Creacion base de datos
create database if not exists GR4_Aeronautica;
USE GR4_Aeronautica;

-- 2. Tabla País
create table Pais (
	ID_Pais int primary key,
    Nombre_Pais varchar(100) not null );
    
-- 3. Tabla Ciudad
create table Ciudad (
	ID_Ciudad int primary key,
    Nombre_Ciudad varchar(100) not null,
    ID_Pais int not null,
    foreign key(ID_Pais) references Pais(ID_Pais));
    
-- 4. Tabla Aueropuerto
create table Aeropuerto (
    ID_Aeropuerto varchar(10) primary key, 
    Nombre_Aeropuerto varchar(150) not null,
    ID_Ciudad int not null,
    foreign key (ID_Ciudad) references Ciudad(ID_Ciudad) );

-- 5. Tabla Aerolina
create table Aerolinea (
    ID_Aerolinea int primary key,
    Nombre_Aerolinea varchar(100) not null
);

-- 6. Tabla Cargos
create table Cargos (
	ID_Cargo int primary key,
    Nombre_Cargo varchar(50) not null
);

-- 7. Tabla Dia
create table Dia (
    Num_Dia int primary key, 
    Nombre_Dia varchar(15) not null
);

-- 8. Tabla Avion
create table Avion (
    ID_Avion int primary key,
    Modelo varchar(50) not null,
    Capacidad_Pasajeros int not null,
    Capacidad_Carga decimal(10,2) not null 
);

-- 9. Tabla Tripulacion
create table Tripulacion (
    ID_Tripulante int primary key,
    Nombres varchar(100) not null,
    Apellidos varchar(100) not null,
    Num_Licencia varchar(50) unique not null,
    ID_Cargo_Base int, 
    foreign key (ID_Cargo_Base) references Cargos(ID_Cargo)
);

-- 10. Tabla programa
create table Programa (
    ID_Programa int primary key,
    ID_Aerolinea int not null,
    ID_Aeropuerto_Origen varchar(10) not null,
    ID_Aeropuerto_Destino varchar(10) not null,
    foreign key (ID_Aerolinea) references Aerolinea(ID_Aerolinea),
    foreign key (ID_Aeropuerto_Origen) references Aeropuerto(ID_Aeropuerto),
    foreign key (ID_Aeropuerto_Destino) references Aeropuerto(ID_Aeropuerto)
);  

-- 11. Tabla Dia_programa
create table Dia_Programa (
    ID_Dia_Programa int auto_increment primary key,
    ID_Programa int not null,
    Num_Dia int not null,
    foreign key (ID_Programa) references Programa(ID_Programa) on delete cascade,
    foreign key (Num_Dia) references Dia(Num_Dia)
);

-- 12. Tabla vuelo
create table Vuelo (
    ID_Vuelo varchar(20) primary key, 
    Fecha date not null,
    Puestos_Ocupados int not null,
    Carga_Ocupada decimal(10,2) not null,
    ID_Programa int not null,
    ID_Avion int not null,
    foreign key (ID_Programa) references Programa(ID_Programa),
    foreign key (ID_Avion) references Avion(ID_Avion)
);

-- 13. tabla Tripulacion_vuelo
create table Tripulacion_Vuelo (
    ID_Vuelo varchar(20),
    ID_Tripulante int,
    ID_Cargo_Vuelo int, 
    primary key (ID_Vuelo, ID_Tripulante),
    foreign key (ID_Vuelo) references Vuelo(ID_Vuelo) on delete cascade,
    foreign key (ID_Tripulante) references Tripulacion(ID_Tripulante),
    foreign key (ID_Cargo_Vuelo) references Cargos(ID_Cargo)
);

