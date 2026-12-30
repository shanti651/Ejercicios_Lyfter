# Paso 1: Primera Forma Normal (1FN)
* Todos los atributos contienen valores atómicos (indivisibles)
* No existen grupos repetitivos ni filas duplicadas
* Se define formalmente la *llave primaria compuesta (VIN Owner)

# Tabla: Cars_1FN

VIN_Owner PK|VIN|Make|Model|Year|Color|Owner ID|Owner Name|Owner Phone|Insurance Company|Insurance Policy
1|1HGCM82633A|Honda|Accord|2003|Silver|101|Alice|123-456-7890|ABC Insurance|Fire & Theft
2|1HGCM82633A|Honda|Accord|2003|Silver|102|Bob|987-654-3210|XYZ Insurance|Full Cover
3|5J6RM4H79EL|Honda|CR-V|2014|Blue|103|Claire|555-123-4567|DEF Insurance|Collision
4|1G1RA6EH1FU|Chevrolet|Volt|2015|Red|104|Dave|111-222-3333|GHI Insurance|Basic Legal


# Paso 2: Segunda Forma Normal (2FN)
* Cumple con la 1FN.
* Se eliminan las *dependencias parciales* (ningún atributo no clave depende solo de una parte de la llave primaria compuesta):
  * "Make", "Model", "Year" y "Color" dependen únicamente de "VIN"
  * "Owner Name" y "Owner Phone" dependen únicamente de "Owner ID"
  * "Insurance Company" y "Insurance Policy" dependen de ambos "(VIN, Owner ID)"

# Tabla: VIN_2FN
VIN|Make|Model|Year|Color
1HGCM82633A|Honda|Accord|2003|Silver
5J6RM4H79EL|Honda|CR-V|2014|Blue
1G1RA6EH1FU|Chevrolet|Volt|2015|Red

# Tabla: Owner_2FN
Owner ID|Owner Name|Owner Phone
101|Alice|123-456-7890
102|Bob|987-654-3210
103|Claire|555-123-4567
104|Dave|111-222-3333

# Tabla: VIN_Owners_2FN
VIN_Owner PK|VIN|Owner ID|Insurance Company|Insurance Policy
1|1HGCM82633A|101|ABC Insurance|Fire & Theft
2|1HGCM82633A|102|XYZ Insurance|Full Cover
3|5J6RM4H79EL|103|DEF Insurance|Collision
4|1G1RA6EH1FU|104|GHI Insurance|Basic Legal


## Paso 3: Tercera Forma Normal (3FN) — Solución Final
**Reglas aplicadas:**
* Cumple con la 2FN.
* Se eliminan las **dependencias transitivas** (ningún atributo no clave debe depender de otro atributo no clave)
Justificación:
En este paso se eliminaron dos dependencias transitivas detectadas en las tablas anteriores:
* Marcas y modelos: En VIN_2FN, el modelo del carro (Model) ya define cuál es su marca (Make), por lo que no dependía directamente del VIN. Se separaron en las tablas Makes y Models, dejando solo Model ID como llave foránea en Cars.
* Compañías y pólizas de seguro: En VIN_Owners_2FN, la compañía aseguradora y la póliza estaban juntas en la misma relación junto con el dueño. Se separaron en Insurance_Companies e Insurance_Policies (donde cada póliza referencia a su compañía con Company ID), y se creó Cars_Insurances para asociar cada póliza directamente al vehículo (VIN) y no a la persona.


# Tabla: Makes
ID|Make
1|Honda
2|Chevrolet

# Tabla: Models
ID |Model|Make ID
1|Accord|1
2|CR-V|1
3|Volt|2

# Tabla: Cars
VIN|Model ID|Year|Color
1HGCM82633A|1|2003|Silver
5J6RM4H79EL|2|2014|Blue
1G1RA6EH1FU|3|2015|Red

# Tabla: Owners
Owner ID|Owner Name|Owner Phone
101|Alice|123-456-7890
102|Bob|987-654-3210
103|Claire|555-123-4567
104|Dave|111-222-3333

# Tabla: VIN_Owners
VIN_Owner PK|VIN|Owner ID
1|1HGCM82633A|101
2|1HGCM82633A|102
3|5J6RM4H79EL|103
4|1G1RA6EH1FU|104

# Tabla: Insurance_Companies
ID|Insurance Company|Insurance Policy
1|ABC Insurance
2|XYZ Insurance
3|DEF Insurance
4|GHI Insurance

# Tabla: Insurance_Policy 
ID|Policy Name| Company ID
1|Fire & Theft|1
2|Full Cover|2
3|Collision|3
4|Basic Legal|4


# Tabla: Cars_Insurances
ID PK|VIN|InSURANCE Policy ID
1|1HGCM82633A|1
2|1HGCM82633A|2
3|5J6RM4H79EL|3
4|1G1RA6EH1FU|4