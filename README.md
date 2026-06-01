# Procesador_RISCV
# Procesador RISC-V de un Ciclo en VHDL

## Descripción

Este proyecto implementa un procesador RISC-V de un solo ciclo desarrollado en VHDL. El diseño fue realizado con fines académicos para estudiar la organización interna de un procesador, el flujo de datos (*datapath*) y la interacción entre la unidad de control, la ALU, el banco de registros y las memorias.

La implementación soporta un subconjunto del conjunto de instrucciones RISC-V correspondiente a los formatos:

* Tipo R
* Tipo I
* Tipo S

No se incluyen instrucciones de bifurcación (tipo B), saltos, multiplicación/división ni manejo de excepciones.

---

## Arquitectura

El procesador está compuesto por los siguientes módulos principales:

* **PC (Program Counter)**: genera la dirección de la instrucción actual.
* **ROM**: memoria de instrucciones.
* **Control Unit**: genera las señales de control a partir del opcode.
* **Register File (RF)**: banco de registros de propósito general.
* **Sign Extend**: extensión de signo para operandos inmediatos.
* **ALU Control**: decodifica la operación específica de la ALU.
* **ALU**: realiza operaciones aritméticas y lógicas.
* **RAM**: memoria de datos.
* **Multiplexores**: selección de operandos y datos de escritura.

Todas las instrucciones se ejecutan en un único ciclo de reloj.

---

## Instrucciones Implementadas

### Tipo R

| Instrucción | Descripción                                  |
| ----------- | -------------------------------------------- |
| ADD         | Suma entre registros                         |
| SUB         | Resta entre registros (si está implementada) |
| AND         | Operación lógica AND (si está implementada)  |
| OR          | Operación lógica OR (si está implementada)   |

### Tipo I

| Instrucción | Descripción                    |
| ----------- | ------------------------------ |
| ADDI        | Suma inmediata                 |
| LW          | Carga de palabra desde memoria |

### Tipo S

| Instrucción | Descripción                          |
| ----------- | ------------------------------------ |
| SW          | Almacenamiento de palabra en memoria |

---

## Programa de Prueba

La ROM contiene el siguiente programa utilizado para validar el funcionamiento del procesador:

```assembly
addi x1, x0, 5
addi x2, x0, 3
add  x3, x1, x2
sw   x3, 0(x0)
lw   x4, 0(x0)
```

### Resultado esperado

| Registro/Memoria | Valor |
| ---------------- | ----- |
| x1               | 5     |
| x2               | 3     |
| x3               | 8     |
| mem[0]           | 8     |
| x4               | 8     |

La ejecución correcta de este programa verifica:

* Operaciones inmediatas (tipo I).
* Operaciones entre registros (tipo R).
* Escritura en memoria (tipo S).
* Lectura desde memoria.

---

## Simulación

La validación del diseño se realizó mediante simulación utilizando un testbench con:

* Reloj de período: 20 ns.
* Reset asíncrono activo en alto.
* Ejecución secuencial de cinco instrucciones.

Durante la simulación puede observarse el avance del contador de programa, la actualización del banco de registros y las operaciones de lectura/escritura en memoria.

---

## Estructura del Proyecto

```text
├── RISCV_Processor.vhd
├── PC.vhd
├── ROM.vhd
├── RF.vhd
├── ALU32.vhd
├── ALU_Control.vhd
├── Control.vhd
├── RAM.vhd
├── Sign_Extend.vhd
├── Testbench.vhd
└── README.md
```

---

## Herramientas Utilizadas

* VHDL
* ModelSim
* Intel Quartus Prime (opcional para síntesis)

---

## Limitaciones Actuales

* No soporta instrucciones de bifurcación (B-Type).
* No soporta instrucciones de salto (`jal`, `jalr`).
* No implementa pipeline.
* No incluye detección de riesgos (*hazards*).
* No incluye manejo de interrupciones o excepciones.

---

## Trabajo Futuro

Algunas posibles extensiones del proyecto son:

* Implementación de instrucciones tipo B.
* Implementación de instrucciones de salto.
* Soporte para más operaciones de la ALU.
* Incorporación de pipeline.
* Implementación de mecanismos de detección y resolución de hazards.
* Síntesis e implementación en FPGA.
