# Procesador RISC-V monociclo en VHDL

## Descripción

Este proyecto implementa un procesador RISC-V
monociclo de 32 bits utilizando VHDL. Fue desarrollado
como proyecto académico de arquitectura de computadores
en la Universidad Autónoma de San Luis Potosí (UASLP).

El objetivo principal es estudiar la arquitectura
de procesadores, el diseño del camino de datos,
la decodificación de instrucciones, la lógica de
control y la organización de memoria mediante una
implementación modular de hardware.

## Arquitectura

El procesador está compuesto por los siguientes módulos:

| Módulo | Descripción |
|---|---|
| Program Counter (PC) | Gestión de direcciones de instrucciones |
| ROM | Memoria de instrucciones |
| Register File (RF) | Banco de registros de propósito general |
| Control Unit | Generación de señales de control |
| ALU Control | Decodificación de operaciones de la ALU |
| ALU | Operaciones aritméticas y lógicas |
| RAM | Memoria de datos |
| Sign Extend | Extensión de signo de operandos inmediatos |
| Sumador | Cálculo de direcciones |

La arquitectura ejecuta instrucciones en un único
ciclo de reloj, sin segmentación (pipeline).

## Instrucciones soportadas

La implementación actual soporta un subconjunto
del conjunto de instrucciones RISC-V:

- Tipo R: Operaciones entre registros.
- Tipo I: Operaciones inmediatas y lectura de memoria.
- Tipo S: Escritura en memoria.

## Estructura del repositorio

- `RISCV_Processor.vhd`: Módulo principal.
- `RISCV_Processor_TB.vhd`: Testbench del procesador.
- `PC.vhd`: Contador de programa.
- `ROM.vhd`: Memoria de instrucciones.
- `RAM.vhd`: Memoria de datos.
- `RF.vhd`: Banco de registros.
- `Control.vhd`: Unidad principal de control.
- `ALU_Control.vhd`: Unidad de control de la ALU.
- `ALU32.vhd`: Unidad aritmética y lógica de 32 bits.
- `SUM.vhd`: Sumador.
- `Sign_extend.vhd`: Unidad de extensión de signo.

## Verificación funcional

Se incluye un testbench en VHDL para evaluar
la ejecución de instrucciones, la actualización
de registros y las operaciones de memoria.

El diseño fue simulado mediante ModelSim.

## Herramientas utilizadas

- VHDL
- ModelSim
- Intel Quartus Prime

## Limitaciones actuales

- Soporte parcial del conjunto de instrucciones RISC-V.
- Sin instrucciones de bifurcación o salto.
- Sin segmentación.
- Sin manejo de interrupciones o excepciones.

## Posibles extensiones

- Ampliación del conjunto de instrucciones.
- Lógica de control para bifurcaciones y saltos.
- Arquitectura segmentada.
- Implementación en FPGA y evaluación de rendimiento.

## Autor

Rodrigo Paniagua Meza

Estudiante de Ingeniería Electrónica  
Universidad Autónoma de San Luis Potosí (UASLP)  
México, 2026
