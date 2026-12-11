# Controler Digital pentru Lift (SystemVerilog / FPGA)

Sistem digital secvențial ierarhic proiectat și verificat în SystemVerilog pentru platforme FPGA, care implementează logica de control a unui lift cu automat cu stări finite (FSM), numărător de etaje, temporizator pentru deschiderea/închiderea ușilor și indicare one-hot a etajului curent.

## Ierarhia Modulelor

- top.sv — Modulul principal care interconectează divizorul de frecvență, automatul FSM, numărătoarele și decodificatorul de ieșire.
- fsm.sv — Automatul cu stări finite (FSM) care gestionează deplasarea liftului (urcare, coborâre, staționare) și comanda ușilor.
- freq_div.sv — Divizor de frecvență care generează semnalul de tact pentru tranzițiile de stare și temporizări.
- floor_counter.sv — Numărător bidirecțional care urmărește etajul curent al liftului.
- door_counter.sv — Numărător de temporizare care controlează durata menținerii ușilor deschise.
- decodor1hot.sv — Decodificator one-hot care activează semnalizarea corespunzătoare etajului curent.
- testbench.sv — Modul de simulare din Simulation Sources (sim_1) pentru verificarea comenzilor de apelare, a mișcării între etaje și a ciclului ușilor.

## Tehnologii Utilizate

- Limbaj HDL: SystemVerilog (Design RTL și Verificare)
- Mediu de dezvoltare și simulare: Xilinx Vivado (XSim)
