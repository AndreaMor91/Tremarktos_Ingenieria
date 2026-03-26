CREATE DATABASE Proyecto_Ingenieria;
USE Proyecto_Ingenieria;
CREATE TABLE Cliente (
	ID_Cliente INT AUTO_INCREMENT PRIMARY KEY,
    Nombre_Cliente VARCHAR(100) NOT NULL,
    Nombre_Contacto VARCHAR(50),
    Telefono VARCHAR(20),
    Correo VARCHAR(50),
    Direccion VARCHAR(100),
    Tipo_Cliente VARCHAR(20)
    );
CREATE TABLE Proyecto (
	ID_Proyecto INT AUTO_INCREMENT PRIMARY KEY,
	ID_Cliente INT,
	Nombre_Proyecto VARCHAR(150),
	Presupuesto_Total_Estimado FLOAT,
    Presupuesto_Total_Utilizado FLOAT,
	Estado VARCHAR(20),
	Descripcion TEXT,
    FOREIGN KEY (ID_Cliente) REFERENCES Cliente (ID_Cliente)
    );
CREATE TABLE Etapa_Proyecto (
	ID_Etapa INT AUTO_INCREMENT PRIMARY KEY,
    ID_Proyecto INT,
    Nombre_Etapa VARCHAR(100),
    Fecha_Inicio DATE,
    Fecha_Fin_Estimada DATE,
    Fecha_Inicio_Real DATE,
    Fecha_Fin_Real DATE,
    Estado VARCHAR(20),
    FOREIGN KEY (ID_Proyecto) REFERENCES Proyecto (ID_Proyecto)
    );
CREATE TABLE Hito (
	ID_Hito INT AUTO_INCREMENT PRIMARY KEY,
    ID_Proyecto INT,
    Nombre_Hito VARCHAR (100),
    Descripcion TEXT,
    Fecha_Programada DATE,
    Fecha_Cumplimiento DATE,
    Estado VARCHAR(20),
    FOREIGN KEY (ID_Proyecto) REFERENCES Proyecto (ID_Proyecto)
    );
CREATE TABLE Entregable (
	ID_Entregable INT AUTO_INCREMENT PRIMARY KEY,
    ID_Proyecto INT,
    Nombre_Entregable VARCHAR(100) NOT NULL,
    Fecha_Entregable_Compromiso DATE,
    Fecha_Entregable_Real DATE,
    Descripcion TEXT,
    Estado VARCHAR(20),
    FOREIGN KEY (ID_Proyecto) REFERENCES Proyecto (ID_Proyecto)
    );
CREATE TABLE Riesgo (
	ID_Riesgo INT AUTO_INCREMENT PRIMARY KEY,
    ID_Proyecto INT,
    Descripcion TEXT NOT NULL,
    Plan_Mitigacion TEXT,
    Estado VARCHAR(20),
    Probabilidad VARCHAR(20),
    Impacto VARCHAR(20),
    FOREIGN KEY (ID_Proyecto) REFERENCES Proyecto (ID_Proyecto)
    );
CREATE TABLE Recurso (
	ID_Recurso INT AUTO_INCREMENT PRIMARY KEY,
    Unidad_Medida VARCHAR(20),
    Proveedor VARCHAR(150),
    Nombre_Recurso VARCHAR(150),
    Tipo_Recurso VARCHAR(20),
    Descripcion TEXT NOT NULL,
    Cantidad_Disponible FLOAT
    );
CREATE TABLE Asignacion_Recurso (
    ID_Asignacion INT AUTO_INCREMENT PRIMARY KEY,
    ID_Recurso INT,
	ID_Proyecto INT,
    Cantidad_Asignada FLOAT,
    Cantidad_Utilizada FLOAT,
    Fecha_Inicio_Uso DATE,
    Fecha_Fin_Uso DATE,
    FOREIGN KEY (ID_Proyecto) REFERENCES Proyecto(ID_Proyecto),
    FOREIGN KEY (ID_Recurso) REFERENCES Recurso(ID_Recurso),
    UNIQUE (ID_Proyecto, ID_Recurso)
    );
CREATE TABLE Area (
	ID_Area INT AUTO_INCREMENT PRIMARY KEY,
    Nombre_Area VARCHAR(100),
    Descripcion TEXT
    );
CREATE TABLE Empleado (
	ID_Empleado INT AUTO_INCREMENT PRIMARY KEY,
    ID_Area INT,
    Apellido VARCHAR(100) NOT NULL,
    Puesto VARCHAR(100),
    Años_Experiencia INT,
    Telefono VARCHAR(20),
    Email VARCHAR(100),
    Nombre VARCHAR(100) NOT NULL,
    FOREIGN KEY (ID_Area) REFERENCES Area (ID_Area)
    );
CREATE TABLE Formacion_Academica (
	ID_Formacion INT AUTO_INCREMENT PRIMARY KEY,
    ID_Empleado INT,
    Titulo VARCHAR(150) NOT NULL,
    Nivel VARCHAR(50),
    Institucion VARCHAR(150),
    Año_Graduacion INT,
    FOREIGN KEY (ID_Empleado) REFERENCES Empleado (ID_Empleado)
    );
CREATE TABLE Asignacion_Empleado_Proyecto (
    ID_Empleado INT,
    ID_Proyecto INT,
    Rol VARCHAR(100),
    Responsabilidad TEXT,
    Fecha_Inicio_Asignacion DATE,
    Fecha_Fin_Asignacion DATE,
    Horas_Trabajadas FLOAT,
    FOREIGN KEY (ID_Empleado) REFERENCES Empleado (ID_Empleado),
    FOREIGN KEY (ID_Proyecto) REFERENCES Proyecto (ID_Proyecto),
    PRIMARY KEY (ID_Empleado,ID_Proyecto)
    );
CREATE TABLE Costo (
	ID_Costo INT AUTO_INCREMENT PRIMARY KEY,
    ID_Proyecto INT,
    ID_Asignacion INT,
    ID_Empleado INT,
    Tipo_Costo VARCHAR(20),
    Es_Directo BOOLEAN,
    Descripcion TEXT,
    Monto FLOAT,
    Fecha_Registro DATE,
    FOREIGN KEY (ID_Proyecto) REFERENCES Proyecto (ID_Proyecto),
    FOREIGN KEY (ID_Asignacion) REFERENCES Asignacion_Recurso (ID_Asignacion),
    FOREIGN KEY (ID_Empleado) REFERENCES Empleado (ID_Empleado)
    );
DROP DATABASE Proyecto_Ingenieria;
DROP DATABASE Proyecto_Ingenieria;
DROP DATABASE Proyecto_Ingenieria;
DROP DATABASE Proyecto_Ingenieria;
DROP DATABASE proyecto_Ingenieria;