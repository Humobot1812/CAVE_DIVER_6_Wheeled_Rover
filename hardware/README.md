# CAVE DIVER (Armo_bot) — real hardware design

<img src="report/figures/render_front_right.jpg" alt="Rendered view of the CAVE DIVER rover" width="100%"/>

This folder holds the buildable design of the CAVE DIVER six-wheeled rover. The simulated `Armo_bot` of this repository was turned
into real, purchasable hardware: every part is bought, cut from sheet, or 3D printed in PETG. The link frames and the joint names of
the URDF are kept, so the software of the repository continues to apply.

> **Status.** This is a design, not a finished robot. Nothing here has been manufactured, assembled or driven. Every result comes
> from the CAD model, the schematic and calculation; chapter 11 of the report lists what was checked and what remains to be proved
> on real hardware.

## Video

[![CAD working animations of the rover](images/armo_bot_real_front_right.png)](https://www.youtube.com/watch?v=YOUR_VIDEO_ID)

**Watch on YouTube:** https://www.youtube.com/watch?v=YOUR_VIDEO_ID

The same film is here as [`CAVE_DIVER_working_animations.mp4`](CAVE_DIVER_working_animations.mp4) (1 min 32 s), and its seven parts
are in [`videos/`](videos/). They are CAD animations: the Fusion model with its joints driven by script, not footage of a built rover.

## At a glance

| Item | Value |
|---|---|
| Size (length × width × height) | 750 × 700 × 404 mm |
| Mass | about 15.3 kg with wiring (estimate) |
| Wheels | six, 100 mm, all driven by 12 V 100 rpm Johnson gear motors, all steered |
| Steering | one MG996R per wheel, ±90° about a vertical axis through the wheel centre, on a 6808 ball bearing: straight, crab, spin on the spot, arcs |
| Suspension | rocker-bogie on 8 mm shafts, 150 mm ground clearance |
| Pan-tilt head | pan ±90° on a turntable with a 6808 ball bearing, tilt ±70°; camera, thermal camera and lamp |
| Computer and controllers | Raspberry Pi 4 (ROS 2), Arduino Nano (drive), ESP32 (payload), PCA9685 (steering) |
| Sensors | RPLIDAR A1M8, Arducam IMX219, MLX90640, MPU-6050, MQ-4, MQ-7, MH-Z19B, oxygen cell, DHT22, two wheel encoders |
| Links | Wi-Fi; 2.4 GHz remote control (FlySky FS-iA6B receiver, i-BUS) |
| Battery | LiPo 3S, 11.1 V, 10 Ah; about 1.5 h of driving on the level (estimate) |
| Structure | 3 mm aluminium plates, acrylic trays, polycarbonate lid, PETG printed frame and joints with brass heat-set inserts |
| Made parts | 58 flat plates from 21 DXF files; 75 printed parts from 27 STL files |
| Wiring | 70 wires and cables and 6 loom sleeves, each with a number and a cut length |

## What is in this folder

| File or folder | Contents |
|---|---|
| [`report/CAVE_DIVER_project_report.pdf`](report/CAVE_DIVER_project_report.pdf) | the project report, 77 pages: requirements, mechanical design, CAD sketches, exploded views, circuit, working principle, calculations, fabrication, checks and limits, bill of materials |
| [`report/CAVE_DIVER_project_report.html`](report/CAVE_DIVER_project_report.html) | the same report as a web page that plays the films; open it from a clone, with `report/figures/` and `videos/` beside it |
| [`CAVE_DIVER_build_guide.md`](CAVE_DIVER_build_guide.md) | the build guide: what to order, cut and print, the assembly order, the wiring, what to command for steering, first power-up |
| [`CAVE_DIVER_Armo_bot_BOM.csv`](CAVE_DIVER_Armo_bot_BOM.csv) | bill of materials, 147 lines |
| [`CAVE_DIVER_wire_list.csv`](CAVE_DIVER_wire_list.csv) | wire list, 76 lines: what each wire joins, its type, its length in the model and the length to cut |
| [`CAVE_DIVER_Armo_bot_real_hardware.f3d`](CAVE_DIVER_Armo_bot_real_hardware.f3d) | the Autodesk Fusion model with its history, joints and parameters |
| [`CAVE_DIVER_Armo_bot_real_hardware.step`](CAVE_DIVER_Armo_bot_real_hardware.step) | the same model as neutral geometry, for any other CAD program |
| [`CAVE_DIVER_Armo_bot.f3d`](CAVE_DIVER_Armo_bot.f3d) | the first stage of the work: the URDF robot rebuilt in CAD from its primitive shapes and colours |
| [`fabrication/dxf/`](fabrication/dxf/) | 21 cutting files, drawn 1:1 in millimetres; each file name gives material, thickness and quantity |
| [`fabrication/stl/`](fabrication/stl/) | 27 printing files for PETG; each file name gives the quantity |
| [`CAVE_DIVER_circuit/`](CAVE_DIVER_circuit/) | KiCad 10 project of the wiring schematic, with its symbol library, netlist, PDF and SVG of the sheet |
| [`images/`](images/) | pictures of the model: views, steering, wiring, openings, printed parts, pan turntable |
| [`videos/`](videos/) | the seven CAD animations and what each one shows |

## Pictures

| | |
|---|---|
| ![Exploded view of the rover](report/figures/exploded_overall.jpg) | ![The steered wheel module](images/armo_bot_real_steering_module.png) |
| Exploded view: deck, hull plates, printed frame, rockers, steered wheels | One of the six steered wheel modules |
| ![Section through the pan turntable](images/armo_bot_pan_turntable_section.png) | ![Wiring in the hull](images/armo_bot_wiring_hull.png) |
| The pan-tilt head turns on a disc carried by a ball bearing; the servo only turns it | Every cable is drawn in the model along its real route |
| ![All printed parts](images/armo_bot_printed_parts.png) | ![The wiring schematic](report/figures/circuit_full.png) |
| Everything orange is a PETG print | The wiring schematic (KiCad), which passes the electrical rules check |

## How to build it

1. Read the [build guide](CAVE_DIVER_build_guide.md) once from start to end; section 1 lists what to check before ordering or cutting.
2. Order the bought parts from the [bill of materials](CAVE_DIVER_Armo_bot_BOM.csv).
3. Have the plates cut from the files in [`fabrication/dxf/`](fabrication/dxf/) and print the parts in [`fabrication/stl/`](fabrication/stl/). Print one corner post and one bearing housing with its hub first, and try the insert and the bearing in them.
4. Assemble in the order of section 4 of the build guide.
5. Cut and fit the cables from the [wire list](CAVE_DIVER_wire_list.csv), following the schematic in [`CAVE_DIVER_circuit/`](CAVE_DIVER_circuit/).
6. Follow the first power-up steps of section 8 of the build guide before the wheels touch the ground.

## For the software

The 22 link frames and the joint names of the URDF are unchanged. New are six steering joints (`mid_*_last_cylinder_joint`, one per
wheel, vertical through the wheel centre, ±90°) and the joint limits. A small steering node has to turn a body velocity into six
steering angles and six wheel speeds; sections 6 and 7 of the build guide and chapter 8 of the report give the equations and the
numbers (wheel radius 0.050 m, track 0.6294 m, wheel positions).

## What was checked, and what was not

- Checked in the model: no solid overlaps another with the rover standing level, in the steering and suspension poses tried, or in 35 poses of the head; every insert hole meets its screw hole; no wire passes through a part or another wire; the parametric history rebuilds without errors.
- Checked on the circuit: the KiCad electrical rules check passes with no errors or warnings, and the netlist was compared pin by pin with the wire list.
- Not checked: nothing was built or powered. No part was analysed for stress, the printed parts were not load-tested, and mass, currents and endurance are estimates.
- Screws, nuts, washers and the inserts themselves are not drawn in the CAD model; their holes are, and their counts are in the bill of materials.
- The design is not sealed and not intrinsically safe: it must not be taken into a place where methane may reach an explosive concentration.

## Tools

Autodesk Fusion (CAD model, joints, renders, animations), KiCad 10 (schematic), and the ROS 2 Humble software of this repository.
GitHub shows the STL files in 3D in the browser.
