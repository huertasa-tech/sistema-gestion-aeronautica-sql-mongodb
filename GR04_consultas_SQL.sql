-- -----------------------------------------------------------------------------------------
-- a) Programas por Aerolínea Informe: identificador y nombre de la aerolínea, día de la 
-- semana y número de programas de vuelo asignados.

SELECT 
    a.ID_Aerolinea,
    a.Nombre_Aerolinea,
    d.Num_Dia,
    d.Nombre_Dia,
    COUNT(DISTINCT p.ID_Programa) AS Numero_Programas
FROM Aerolinea a
INNER JOIN Programa p 
    ON a.ID_Aerolinea = p.ID_Aerolinea
INNER JOIN Dia_Programa dp 
    ON p.ID_Programa = dp.ID_Programa
INNER JOIN Dia d 
    ON dp.Num_Dia = d.Num_Dia
GROUP BY 
    a.ID_Aerolinea,
    a.Nombre_Aerolinea,
    d.Num_Dia,
    d.Nombre_Dia
ORDER BY 
    a.ID_Aerolinea,
    d.Num_Dia;

-- -------------------------------------------------------------------------------------------------------------
 -- b) Despegues por aeropuerto Informe: código de país, nombre de país, código de ciudad, nombre de ciudad, 
 -- código y nombre del aeropuerto de despegue y número total de vuelos realizados. 
 -- Condición: únicamente para ciudades de Colombia.
 
 SELECT 
    p.ID_Pais AS Codigo_Pais,
    p.Nombre_Pais,
    c.ID_Ciudad AS Codigo_Ciudad,
    c.Nombre_Ciudad,
    ap.ID_Aeropuerto AS Codigo_Aeropuerto,
    ap.Nombre_Aeropuerto,
    COUNT(v.ID_Vuelo) AS Total_Vuelos_Realizados
FROM Vuelo v
INNER JOIN Programa pr 
    ON v.ID_Programa = pr.ID_Programa
INNER JOIN Aeropuerto ap 
    ON pr.ID_Aeropuerto_Origen = ap.ID_Aeropuerto
INNER JOIN Ciudad c 
    ON ap.ID_Ciudad = c.ID_Ciudad
INNER JOIN Pais p 
    ON c.ID_Pais = p.ID_Pais
WHERE p.Nombre_Pais = 'Colombia'
GROUP BY 
    p.ID_Pais,
    p.Nombre_Pais,
    c.ID_Ciudad,
    c.Nombre_Ciudad,
    ap.ID_Aeropuerto,
    ap.Nombre_Aeropuerto
ORDER BY 
    c.Nombre_Ciudad,
    ap.Nombre_Aeropuerto;
    
-- ----------------------------------------------------------------------
-- c) Ocupación de vuelos Informe: identificador y nombre de la aerolínea, número de vuelo, modelo del avión, 
-- capacidad del avión, número total de puestos ocupados y número total de puestos vacíos.
-- Condición: solo vuelos que superaron el 70% de su capacidad.

SELECT 
    a.ID_Aerolinea,
    a.Nombre_Aerolinea,
    v.ID_Vuelo,
    av.Modelo,
    av.Capacidad_Pasajeros AS Capacidad_Avion,
    v.Puestos_Ocupados AS Total_Puestos_Ocupados,
    (av.Capacidad_Pasajeros - v.Puestos_Ocupados) AS Total_Puestos_Vacios
FROM Vuelo v
INNER JOIN Programa p 
    ON v.ID_Programa = p.ID_Programa
INNER JOIN Aerolinea a 
    ON p.ID_Aerolinea = a.ID_Aerolinea
INNER JOIN Avion av 
    ON v.ID_Avion = av.ID_Avion
WHERE v.Puestos_Ocupados > (av.Capacidad_Pasajeros * 0.70)
ORDER BY 
    a.ID_Aerolinea,
    v.ID_Vuelo;
    