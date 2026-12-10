# CAVE DIVER (Armo_bot) — build guide for the real rover: six steered wheels, electronics and wiring

Everything here comes from the Fusion model `CAVE_DIVER_Armo_bot_real_hardware.f3d`. The model keeps the URDF link frames
and joint names; the structure, the hole patterns, the electronics layout and now every cable are the buildable design.
Every wheel steers with its own MG996R: each wheel can turn 90 degrees either way about a vertical axis through
its own centre, so the rover can drive in any direction (crab), turn on the spot without scrubbing, or drive as before.

The model has the electronics in detail (boards with their real connectors and terminals), a supply board for the six
steering servos, a remote control receiver, and the complete wiring: 70 wires and cables and the six sleeves of the looms, each one listed in
`CAVE_DIVER_wire_list.csv` with what it joins, its type, its length in the model and the length to cut.

New in this version: nothing is sawn or drilled by hand any more. Every joint between plates (the corner posts and rails of the two
boxes, the blocks under the rocker feet, the fork brackets) and the spacers and sleeves are PETG prints with brass heat-set
inserts. The plates did not change. Each part is now bought, cut from sheet from its DXF file, or printed from its STL file.

Newest change: the pan-tilt head no longer sits on the shaft of the pan servo. It stands on a turntable: a 70 mm disc on a
6808 bearing under the hull roof, the same bearing stack as at the wheels turned upside down (section 3a). The bearing carries
the weight of the head and stops it rocking; the pan servo hangs under the roof and only turns it.

## 0. Where everything is

![Hull tray](images/armo_bot_electronics_hull_map.png)

![Deck tray](images/armo_bot_electronics_deck_map.png)

| Part | Where |
|---|---|
| Raspberry Pi 4 | deck tray, rear right; its USB and Ethernet sockets are reached through the window in the deck rear wall |
| ESP32 DevKit on the payload board | deck tray, rear left |
| Arduino Nano on the drive board | deck tray, front left |
| PCA9685 servo driver | deck tray, front centre |
| Steering power board (the six steering servo plugs) | deck tray, in front of the cable slot |
| I2C hub | deck tray, centre |
| Remote control receiver (FlySky FS-iA6B) | deck tray, right side, in front of the Raspberry Pi; its two antennas stand in the printed holder in the front right corner, under the plastic lid |
| RPLIDAR A1M8 and its USB adapter | scanner on the lid, adapter on the deck tray, front right |
| MQ-4 (methane), MQ-7 (carbon monoxide), MH-Z19B (CO2), DHT22 (humidity and temperature), oxygen sensor | front row of the hull tray, behind the vent slots of the hull front wall |
| MPU-6050 IMU | centre of the hull tray |
| Arducam IMX219, MLX90640 thermal camera, lamp | on the pan-tilt head |
| Two BTS7960 motor drivers, 20 A converter, three small converters, fuses, relay, bus strips | hull tray |
| Battery and low-voltage alarm | rear of the hull floor, behind the hatch |
| Power switch, fan | deck rear wall |

To look inside in Fusion: switch off the light bulb of `up_base_link` to lift the whole deck off the hull, and the body `top_plate`
of `base_link` to open the hull; the body `lid` of `up_base_link` opens the deck (it is a smoked see-through sheet: closed, but you can look through it). The wiring is in the
components whose names start with `harness_`: switch those off to see the boards alone, as in the two pictures above.

### What is open, and why

![Openings, rear left](images/armo_bot_openings_rear_left.png)

![Openings, front right](images/armo_bot_openings_front_right.png)

The two boxes are closed on all six sides. The deck only looks open in some views because its lid is see-through. These are the openings:

| Opening | Where | Why |
|---|---|---|
| 9 slots, 6 x 30 mm | hull front wall | the gas, CO2, oxygen and humidity sensors sit right behind them and must be in the cave air |
| 4 slots each side, 12 x 30 mm | hull side walls | air past the motor drivers and converters |
| 4 slots each side, 12 x 22 mm, and the 38 mm fan hole | deck side walls and rear wall | the fan draws air in through the slots, over the Raspberry Pi, and out at the back |
| Window 62 x 24 mm | deck rear wall | USB and Ethernet sockets of the Raspberry Pi |
| Cut-out 21 x 15 mm | deck rear wall | filled by the power switch |
| Slot 56 x 8 mm | deck front wall | camera ribbon and the cables to the pan-tilt head |
| Two 16 mm holes each side | hull side walls | rubber grommets for the looms to the wheels |
| 14 mm hole and 49 mm hole | hull top plate, in front of the deck | lead of the pan servo; hub of the pan turntable (the turntable disc covers that hole) |
| 18 mm hole | lid, under the LiDAR | LiDAR cable |
| 4 slots, 3 x 25 mm | hull floor | battery straps |

The screw holes look open in the model because screws, nuts and inserts are not drawn (section 9); on the rover every one of them is filled.
If the rover has to keep out dust or spray: glue fine stainless mesh behind the slots, put a 40 mm fan guard with a filter on the fan hole
and a grommet in the 14 mm hole. Do not close the slots in the hull front wall: the gas sensors would read the air inside the box.

## 1. Check before you order or cut

| Check | Why |
|---|---|
| Motors are **Grade A, encoder-ready** Johnson 12 V 100 rpm | about 4.3 kg-cm per motor on a 20 degree slope at 15.1 kg; standard grade is rated 5.7 kg-cm, Grade A 10 kg-cm or more |
| Motor face: 6 x M3 on a 31 mm circle, shaft 7 mm off the gearbox centre | this pattern is cut into the fork leg plates |
| Wheel is 100 mm in diameter and 40 mm wide on a 6 mm D shaft | the fork leaves 4 mm over the tyre and 4.5 mm beside it |
| Steering servos are the **180 degree** MG996R, with **aluminium 25T disc horns** (four M3 threads on a 14 mm circle) | the 360 degree version cannot hold an angle; the plastic horn cannot take the M3 screws |
| Bearing is a 6808-2RS, 40 x 52 x 7 mm | the printed housing and hub are made for it |
| Hole patterns marked *nominal* in the BOM | BTS7960, the converters, the gas sensor modules, the thermal camera, the three prototyping boards and the terminal strips are clone parts whose holes vary; they all sit on the two acrylic trays, so only a tray needs re-drilling |
| Battery is about 180 x 72 x 28 mm | it must pass the rear hatch (334 x 124 mm) and sit between the strap slots |
| Printer bed is 180 x 180 mm or larger, and it prints PETG | the longest printed part is 188.6 mm: straight on a 220 mm bed, corner to corner on a 180 mm bed |
| Inserts are M3 x 5 x 4 (5.0 mm knurl, 4.0 mm long) | their holes are 4.4 mm; for another insert change `m3_insert_hole` in the model and export the STL files again |

## 2. Cut, drill and print

Every part of the rover is one of these three. Nothing is sawn, filed or drilled by hand:

| How it is made | Parts | Files |
|---|---|---|
| Bought | motors, wheels, servos, all bearings (6808, KFL08), shaft supports, 8 mm shafts and collars, every board, sensor and connector, screws, inserts and standoffs | the BOM |
| Cut from sheet (laser, water jet or router; the files are 1:1) | 58 flat plates of 21 kinds: hull, deck, trays, rocker plates, steering plates and rings, the plate and the disc of the pan turntable | `fabrication/dxf` |
| 3D printed in PETG | 75 parts from 27 files: the frames of hull and deck (8 corner posts, 16 rail halves), 6 rocker foot blocks, 6 fork brackets, 18 rocker spacers, 4 pivot sleeves, the bearing housing and the hub of each steering joint and of the pan turntable (7 + 7), pan bracket, tilt yoke, antenna holder | `fabrication/stl` |

![Printed parts](images/armo_bot_printed_parts.png)

The hand work that is left: tapping M3 in five kinds of plate (below), pressing the inserts into the prints, and cutting the eight 8 mm
shafts to 153 mm if they do not come cut to length.

Flat parts: the DXF files in `fabrication/dxf` are 1:1 in millimetres; the file name gives material, thickness and quantity.
Aluminium is 3 mm 5052, except the two kinds of small ring (`steer_bearing_clamp`, `steer_inner_retainer`), which are **2 mm**.
The trays are 3 mm acrylic, the deck lid is 3 mm polycarbonate (plastic, so the Wi-Fi radios and the remote control receiver are not
inside a metal box; a smoked see-through sheet, as in the model, also lets you read the LEDs of the boards).
The inner and outer plate of a rocker are the same part, and the steering parts are the same at all six wheels.
One flat part changed in this version: the hull top plate. Its servo window and four tab holes became the round 49 mm hole over
the pan bearing with four 2.5 mm holes round it. Two flat parts are new (`pan_servo_plate`, `pan_turntable_disc`) and a seventh
`steer_inner_retainer` ring is needed. The other 18 DXF files are the same as before, so plates that are already cut stay good.

**Tap M3** in the four 2.5 mm holes of every clamp ring and every retainer ring, in the four 2.5 mm holes round the servo
window of every head plate and of the pan servo plate, and in the four 2.5 mm holes round the 49 mm hole of the hull top plate
(84 threads). Those are threads because no nut can be reached there once a head or the turntable is together.

### Printed parts

PETG, 0.4 mm nozzle, 0.2 mm layers, nozzle about 240 degrees and bed about 80 degrees. Not PLA: it softens at 55 to 60 degrees,
which a motor mount or a rover left in the sun reaches. No part needs supports when it lies as the table says.
Together the parts hold 1.18 litres of plastic: about 1.25 kg as printed, so buy two 1 kg spools, and allow something like 42 hours of printing.

| Part | Qty | File in `fabrication/stl` | On the bed | Perimeters / infill | Inserts each |
|---|---|---|---|---|---|
| Hull corner post, 123.7 mm | 4 | `frame_hull_corner_post_PETG_x4.stl` | on one leg | 5 / 50 % | 4 |
| Hull rail, rear half, 188.6 mm | 4 | `frame_hull_rail_bottom_left_rear`, `..._bottom_right_rear`, `..._top_left_rear`, `..._top_right_rear` | on one leg | 5 / 50 % | 6 |
| Hull rail, front half, 164.6 mm | 4 | the same four names ending in `_front` | on one leg | 5 / 50 % | 4 |
| Deck corner post, 66.7 mm | 4 | `frame_deck_corner_post_PETG_x4.stl` | on one leg | 5 / 50 % | 4 |
| Deck rail, rear half, 136.6 mm | 4 | `frame_deck_rail_bottom_left_rear`, `..._bottom_right_rear`, `..._top_left_rear`, `..._top_right_rear` | on one leg | 5 / 50 % | bottom 2, top 4 |
| Deck rail, front half, 116.6 mm | 4 | the same four names ending in `_front` | on one leg | 5 / 50 % | bottom 1, top 3 |
| Rocker foot block, 60 x 46 x 20 mm | 6 | `rocker_foot_block_PETG_x6.stl` | open side up | 5 / 50 % | 8 |
| Fork bracket, 50 mm | 6 | `fork_bracket_PETG_x6.stl` | standing on one end, so the layers run round the corner | 5 / 100 % | 4 |
| Rocker spacer, 12 x 46 mm | 18 | `rocker_spacer_12x46_PETG_x18.stl` | standing | 4 / 100 % | none |
| Pivot sleeve, 12 x 7.3 mm | 4 | `pivot_sleeve_12x8_PETG_x4.stl` | standing | 100 % | none |
| Bearing housing (6 wheels, 1 pan turntable) | 7 | `steer_bearing_housing_PETG_x7.stl` | turned over: flat top face on the bed, bearing pocket up | 4 / 50 % | none |
| Hub (6 wheels, 1 pan turntable) | 7 | `steer_hub_PETG_x7.stl` | flange on the bed | 5 / 100 % | none |
| Pan bracket, 58 x 46.5 x 75.5 mm | 1 | `pan_bracket_PETG_x1.stl` | back wall on the bed, as before: the base and both uprights then stand up from it | 4 / 40 % | none |
| Tilt yoke | 1 | `tilt_yoke_PETG_x1.stl` | sensor plate on the bed | 4 / 40 % | none |
| Antenna holder | 1 | `rc_antenna_holder_PETG_x1.stl` | on its back (the face without the groove) | 4 / 40 % | none |

![Printed frame of the hull](images/armo_bot_printed_frame.png)

**The frame.** Posts and rails are L sections, 20 x 20 mm with 5 mm legs, a 2 mm fillet inside and a 1 mm chamfer on the outside corner
so that they sit right into the corner the plates make. They lie against the plates on the same faces and carry their holes in the same
places as the aluminium angle of the earlier versions, which is why no plate had to change.
Each rail is printed in two halves so that it fits a small printer; the halves leave 0.3 mm between each other and to the posts, and the
posts stop 0.3 mm short of the roof or lid, so no printed piece can hold a plate off its seat.
The eight rail halves of a box are eight different files, named for where they go: `bottom` or `top`, `left` or `right`
(the rover's own left is +Y), `rear` or `front`. Write the name on each piece as it comes off the printer; left and right are mirror images.
The four corner posts of a box are one part.

**Heat-set inserts.** Every 4.4 mm hole in a printed part takes a brass insert M3 x 5 x 4 (5.0 mm knurl, 4 mm long): 164 in all
(hull frame 56, deck frame 36, foot blocks 48, fork brackets 24). Press them in with a soldering iron at about 230 degrees,
always from the face that will lie against a plate: the two outside faces of a post, rail or fork bracket, the underside and
the two long outside walls of a foot block. Stop when the insert is level with the face and press the face on a cold flat plate
while it is still soft. The plate then bears on brass, so the screw does not work loose as the plastic settles.
All screws into inserts are M3 x 8 through the 3 mm plates; only the eight that hold the deck down are M3 x 12 (below). Do them
up gently: snug, then an eighth of a turn.
The deck bottom rails also have plain 3.2 mm holes: the screws that hold the deck go down through them and through the hull top
plate into the inserts of the hull top rails, so roof and deck lift off together from above.

Print one hull corner post first and try an insert and a screw in it before printing the rest.
Then print one bearing housing and one hub and try the bearing: it should push into the pocket and onto the barrel by hand or with light pressure in a vice.
If it is loose or will not go, change `steer_bearing_od` or `steer_bearing_bore` in the model by a tenth and export again.
The pocket and the barrel are 0.2 mm shorter than the bearing on purpose: that is what lets the two rings clamp it.

Flat parts that changed for the wiring (cut them from the files of this version, not from an earlier one):

| Part | What changed |
|---|---|
| `hull_top_plate` | the cable slot to the deck is 60 x 20 mm |
| `deck_tray` | opening of 64 x 24 mm over that slot; four more 2.2 mm holes for the steering power board; two 3.2 mm holes for the antenna holder |
| `deck_front_wall` | slot of 56 x 8 mm for the camera ribbon and the cables to the pan-tilt head |
| `hull_side_wall` | the two 16 mm grommet holes are at mid height, 137.5 mm in front of and 57.5 mm behind the centre |
| `rocker_bogie` | a 16 mm cable hole 37.5 mm in front of the pivot, level with it |
| `hull_tray` | board holes for the layout of the hull picture above |

## 3. How a steered wheel is built

From the tyre upward, heights above the wheel axis:

| Height (mm) | Part | Turns with the wheel? |
|---|---|---|
| 34 to 54 | printed fork bracket, in the corner between the fork leg plate (which carries the motor) and the fork top plate | yes |
| 54 to 57 | fork top plate | yes |
| 57 to 61 | flange of the printed hub (its barrel goes up through the bearing; the servo horn sits inside, on a 6.3 mm floor) | yes |
| 59 to 61 | bearing clamp ring, 2 mm above the fork top plate | no |
| 61 to 68 | 6808 bearing in the printed housing (61.2 to 76) | outer ring no, inner ring yes |
| 68 to 70 | inner retainer ring | yes |
| 76 to 79 | steering head plate; the feet of the two rocker plates stand on it | no |
| 79 to 99 | printed foot block between the two feet: it is screwed down to the head plate and sideways to both feet | no |
| 71.7 to 108.2 | MG996R, shaft down through the head plate, tabs on top of the plate | no |

The bearing carries the wheel load and every side load; the servo only turns. Three screw lengths do the whole stack:
M3 x 12 (fork top plate and hub floor into the horn), M3 x 16 (fork top plate and hub into the retainer ring) and
M3 x 20 (head plate and housing into the clamp ring). The two printed joints of a wheel take M3 x 8 into their inserts.

![Foot block](images/armo_bot_printed_foot_block.png)

![Fork bracket](images/armo_bot_printed_fork_bracket.png)

The wheel load does not go through either print as bending: the rocker feet stand straight on the head plate, and the fork top
plate sits on the top edge of the fork leg plate. The foot block holds the feet square and in place; the fork bracket keeps the
fork from closing under the load, which pulls on its two upper inserts with about twice the wheel load between them:
25 to 30 N each when the rover stands. CNC Kitchen measured about 1170 N to pull an M3 heat-set insert out of PETG (2020, a
single test, and not this short insert), so there is a wide margin even at a fraction of that; it is not a stress analysis (section 9).

## 3a. How the pan turntable is built

The head used to sit on the output shaft of the pan servo: its whole weight, and every knock that rocked it, went through the 6 mm
shaft and the small bearings inside the servo, and the play of those bearings showed as wobble at the cameras. Now the head stands
on a turntable. It is the bearing stack of a wheel turned upside down and hung under the hull roof:

![Section through the pan turntable](images/armo_bot_pan_turntable_section.png)

Heights above the top face of the hull roof, on the pan axis (minus is under the roof):

| Height (mm) | Part | Turns with the head? |
|---|---|---|
| 4 to 8 | base of the printed pan bracket; the uprights for the tilt servo and the yoke pivot stand on it | yes |
| 1 to 4 | turntable disc, 3 mm aluminium, 70 mm across, 1 mm above the roof | yes |
| -3 to 1 | flange of the printed hub, in the 49 mm hole of the roof (2.5 mm clear all round) | yes |
| -3 to 0 | hull roof: the rim of its hole lies on the outer ring of the bearing and holds it down | no |
| -10 to -3 | 6808 bearing in the pocket of the printed housing (housing: -18 to -3.2) | outer ring no, inner ring yes |
| -12 to -10 | inner retainer ring: four screws pull the hub down on to the inner ring | yes |
| -7.8 to -5.3 | flange of the aluminium horn, inside the hub, bolted to its 6.3 mm floor | yes |
| -21 to -18 | pan servo plate; it closes the housing from below | no |
| -50.2 to -11.4 | MG996R pan servo, shaft up, hanging from the plate by its tabs (tabs at -23.4 to -21) | no |

What carries what: the weight of the head goes from the bracket through the disc and the hub flange into the inner ring, through
the balls into the outer ring and the housing, and by four screws into the roof. A push that tries to tip the head is taken by the
same bearing across its 46 mm ball circle, not by the servo shaft. The servo spline only passes torque: the horn slides on to it
and is not pulled against it.

| Screws | From | Through | Into |
|---|---|---|---|
| 4 x M3 x 20, socket head | below | pan servo plate, housing | threads in the hull roof |
| 4 x M3 x 20, socket head | above | bracket base, disc, hub (31.5 mm circle) | threads in the retainer ring |
| 4 x M3 x 16, button head | above | bracket base, disc, hub floor (14 mm circle) | threads in the horn |
| 4 x M3 x 8, pan head | below | servo tabs | threads in the pan servo plate |

![Parts of the pan turntable](images/armo_bot_pan_turntable_exploded.png)

The disc covers the hole in the roof like a lid with a 1 mm gap under it and the bearing is sealed (2RS), so dust and dripping
water do not get into the hull there. The tilt axis, the cameras and the travel (pan 90 degrees either way, tilt 70 degrees either
way) are where they were: the pan and tilt joints of the URDF did not move. The bracket is 14.1 mm longer at the bottom, because
the head used to start on the servo horn, 18.1 mm above the roof, and now starts on the disc, 4 mm above it.

![Pan servo under the roof](images/armo_bot_pan_turntable_below.png)

## 4. Assembly order

1. **Steering heads (6).** Build each head for its own corner: rear-left, middle-left and front-right are one hand,
   front-left, middle-right and rear-right are the mirror image. The rule in step 5 gives the right hand by itself.
   1. Press a bearing into each housing from the open side, onto the shoulder.
   2. Fork: screw the fork leg plate to the printed fork bracket, the bracket on the motor side and flush with the top edge of the plate
      (2 x M3 x 8 from the wheel side into its inserts), then the fork top plate onto the bracket (2 x M3 x 8 from above).
      Bolt the motor to the leg plate from the wheel side (6 x M3 x 6).
   3. Drop the horn into the hub, flange down. Hub on the fork top plate, 4 x M3 x 12 from below into the horn.
   4. Lay the clamp ring loose round the hub flange. Push the hub barrel up into the bearing, lay the retainer ring on the inner ring,
      4 x M3 x 16 from below into the retainer. The fork must now turn freely with no play.
   5. Head plate on the housing: the long end of the plate and the notch of the housing both point toward the rocker pivot,
      the four foot block holes toward the hull (this decides which face of the plate is up). 4 x M3 x 20 from above into the clamp ring.
   6. Servo: set it to the middle of its travel first (1500 us). Lower it through the window, body toward the pivot, into the horn
      with the wheel pointing straight ahead: wheel axle across the plate, motor on the side of the four foot block holes.
      Fit the four tab screws loosely (M3 x 8 into the threads of the plate, no rubber grommets),
      swing the fork left and right by hand so the servo centres itself on the bearing, then tighten.
      If the tabs do not reach the plate with the horn seated, put washers under them; never pull them down with the screws.
      Leave out the screw in the middle of the horn: the horn cannot come off, and without it a servo lifts out from above.
2. **Rockers (4).** Bolt one KFL08 to the inside of each plate, bosses facing each other (M4). Put the printed 46 mm spacers between
   the two plates, each on an M5 x 60 bolt: head straight on the outer plate, washer and nyloc nut on the inner plate, about 1.5 N m
   (it clamps plastic). Three in a rear rocker, six in a bogie.
3. **Heads onto rockers.** Screw a foot block on top of each head plate, open side up (4 x M3 x 8 from below into its floor inserts; turn the
   fork aside to reach them). Lower the rocker over it so that its two feet stand on the head plate either side of the block, and
   screw each foot to the block (2 x M3 x 8 from outside). Fit the encoders to the two **front** motors.
4. **Hull side walls.** Clamp each pivot shaft and stop rod in an SHF8 pair through the wall (inside and outside flange on the same two M5 bolts).
   The shafts must stick out 135 mm from the outside face of the wall.
5. **Hull box.** With the inserts in all posts and rail halves (section 2), screw the rail halves and posts to the side walls from outside
   (M3 x 8), each piece where its file name says, then the bottom plate from below, then the front wall.
6. **Rockers on.** Slide each rocker onto its pivot shaft with the stop rod through the arc slot; then the printed sleeve, tie plate and two collars.
   Tighten the bearing set screws with the rocker centred between wall and tie plate.
   Check the travel: rear rockers 0 to 16 degrees down, bogies 0 to 60 degrees with the front wheel rising.
7. **Wheels.** Push on until the tyre is 4.5 mm from the fork leg plate, which puts the middle of the tyre on the steering axis;
   tighten the grub screw on the D flat and add the M3 screw and washer in the shaft end.
8. **Looms.** The cables of the three wheels of a side run in braided sleeving (pictures in section 5):
   1. A 12 mm sleeve, the wall loom, starts inside the bogie, between its two plates and 37.5 mm in front of the pivot. It goes through the
      16 mm hole of the inner bogie plate, through the front grommet into the hull, along the inside of the side wall, out again through
      the rear grommet and down the arm of the rear rocker to the rear steering head.
   2. Two 10 mm sleeves run from the same point down the front arm and the middle arm of the bogie; a T-boot (or a wrap of tape) joins the three.
   3. In the front-arm sleeve: motor cable, servo lead and encoder cable of the front wheel. In the middle-arm sleeve: motor cable and servo lead
      of the middle wheel. The wall loom carries those five cables into the hull and, beyond the rear grommet, the motor cable and servo lead of the rear wheel.
   4. Cut every cable to the length in the wire list before it goes into its sleeve, and mark both ends with the wire number.
   5. Where the loom crosses from the hull wall to a rocker it is 37.5 mm (bogie) or 42.5 mm (rear rocker) from the pivot axis, so that end
      swings up to 38 mm when the bogie goes through its 60 degrees. Leave the sleeve free between the grommet and the rocker plate with about
      15 mm of slack (the cut lengths allow for it), fit the grommets, and swing each rocker through its travel: the sleeve must neither pull
      tight nor rub on a plate edge.
9. **Cables at the wheels.** At each steering head the cables leave the sleeve. The servo lead goes straight to the servo, which does not turn.
   The two cores of the motor cable (and the encoder cable at the front wheels) go down to the motor, which turns with the wheel: give them a free
   loop of about 100 mm in spiral wrap between the last tie on the head and the motor. Turn each wheel by hand from stop to stop:
   the loop must neither pull tight nor touch the tyre.
10. **Hull tray.** Mount the boards on the tray on the bench and wire them as far as the bus strips (section 5). Fit the tray on its eight 6 mm spacers.
    Inside the hull the cables leave the wall loom opposite the part they go to: the three motor cables at their motor driver,
    the servo leads and the encoder cable further aft, from where they cross to the cable slot.
11. **Top plate and pan turntable** (section 3a). Build the turntable on the top plate on the bench, before the plate goes on the hull:
    1. Press the seventh 6808 into the pocket of its housing. Push the hub through the bearing from the pocket side until its flange sits on the inner ring.
       Lay the retainer ring on the end of the barrel, on the other side of the bearing; a strip of tape holds it there until its screws are in.
    2. Hold this unit under the top plate, pocket up, so that the hub flange comes up through the 49 mm hole. From above lay the turntable disc on
       the flange and the pan bracket on the disc, uprights to the rear. Fit the 4 x M3 x 20 through bracket, disc and hub into the retainer ring.
    3. Drop the aluminium horn into the hub from below, flange against the hub floor, and fit the 4 x M3 x 16 from above into it.
       Thread locker on all eight, snug only. (The tilt servo is not in the bracket yet: it would cover these screws.)
    4. Turn the housing so that its notch points to the rear, toward the 14 mm cable hole. Pan servo plate under the housing, servo window to the rear;
       4 x M3 x 20 from below through plate and housing into the threads of the top plate. Snug only: the thread is 2 mm of aluminium.
       The disc must now turn freely by hand, 1 mm above the plate, with no rocking and no play up and down.
    5. Pan servo: set it to the middle of its travel (1500 us) with the bracket pointing forward. Push its spline up into the horn from below,
       body to the rear, and fit 4 x M3 x 8 through the tabs into the threads of the servo plate. As at the wheels: washers on the tabs if they do
       not reach the plate, never pull them up with the screws, and leave out the screw in the middle of the horn. The servo then comes out
       downward on its four tab screws without touching the head.

    The lead of the pan servo (W63) comes down through the 14 mm hole behind the turntable.
    The top plate is held by the same screws as the deck frame in the next step, into the inserts of the hull top rails (plus two M3 x 8 at the front).
    Feed everything that goes up to the deck through the 60 x 20 mm slot before the plate goes down.
12. **Deck.** Screw the deck rail halves and posts to the deck walls (M3 x 8 into their inserts), set the frame on the top plate and fix both with
    the eight shared screws (M3 x 12 with washers, down through the plain holes of the deck bottom rails), fit the deck tray on its 10 mm spacers
    with the cable bundle through its opening, fan and switch on the rear wall. Receiver on foam tape, antenna holder on its two M3 screws.
    Plug in as in section 5.
13. **Head.** The pan bracket already stands on the turntable (step 11). Tilt servo through the bracket (4 x M3 x 10 with nuts), its plastic horn, yoke, far pivot screw (M3 x 16, nyloc, not tight).
    Camera, thermal camera and lamp on the yoke plate. Their cables and the camera ribbon leave the deck through the slot in its front wall;
    leave a loop of about 80 mm at the head so that it can pan and tilt.
14. **Lid and LiDAR.** LiDAR on four M3 x 18 standoffs on the lid, cable through the 18 mm hole to the adapter. Lid on eight M3 x 8 screws with washers, into the inserts of the deck top rails.
15. **Battery.** In through the rear hatch, two straps, alarm on the balance lead, hatch on four M3 x 8 screws (inserts in the rear posts).

## 5. Wiring

The wire list `CAVE_DIVER_wire_list.csv` has one row per wire: number, signal, where it starts and ends, wire type and colour, length in the
model and length to cut. The numbers below (W01, S1, M1 ...) are the ones in that list and on the wires of the model.

![Hull wiring](images/armo_bot_wiring_hull.png)

![Deck wiring](images/armo_bot_wiring_deck.png)

```mermaid
flowchart LR
  BAT[LiPo 3S 10 Ah] --> F1[30 A fuse] --> K1[Relay 40 A] --> BUS[+12 V bus strip]
  F1 -. 1 A fuse .-> S1[Rocker switch] -. coil .-> K1
  BUS --> DL[BTS7960 left] --> ML[3 left motors]
  BUS --> DR[BTS7960 right] --> MR[3 right motors]
  BUS --> F3[15 A fuse] --> PD[20 A converter 6.0 V] --> SPB[Steering power board] --> ST[6 x MG996R steering]
  BUS --> F2[7.5 A fuse] --> LV[Lever connector]
  LV --> PA[XL4015 A 5.1 V] --> PI[Raspberry Pi 4]
  LV --> PB[XL4015 B 6.0 V] --> SV[2 x MG996R gimbal]
  LV --> PC[LM2596 5.0 V] --> SN[Gas sensors, fan, lamp]
  LV -. 47 k .-> ESP
  PI -- USB --> NANO[Arduino Nano] --> DL
  NANO --> DR
  PI -- USB --> ESP[ESP32] --> SV
  ESP --> SN
  PI -- USB --> LID[RPLIDAR A1M8]
  PI -- CSI --> CAM[Arducam IMX219]
  PI -- I2C --> HUB[I2C hub]
  HUB --> IMU[MPU-6050]
  HUB --> THM[MLX90640]
  HUB --> PCA[PCA9685]
  PCA -- 6 PWM + GND --> SPB
  RC[FS-iA6B receiver] -- i-BUS --> PI
```

### Power

All grounds meet on the ground bus strip.

| Wire | From | To | Size |
|---|---|---|---|
| W01, W02 | battery + (XT60) | 30 A fuse, then relay blade 30 | 12 AWG (the leads of the fuse holder) |
| W03 | relay blade 87 | +12 V bus strip | 12 AWG |
| W04 | battery - | ground bus strip | 12 AWG |
| W22, W23, W20 | piggy-back terminal on relay blade 30 | 1 A fuse, rocker switch, relay coil 86; coil 85 to the ground bus | 22 AWG |
| W05 to W08 | +12 V bus / ground bus | B+ / B- of each BTS7960 | 14 AWG |
| M1 to M6 | M+ / M- of each BTS7960 | its three motors in parallel (same polarity, so all three turn the same way) | 2 x 0.75 mm2 cable per motor |
| W09, W10, W11 | +12 V bus | 15 A fuse, then IN+ of the 20 A converter; IN- to the ground bus | 14 AWG |
| W24, W25 | OUT+ / OUT- of the 20 A converter (set to 6.0 V) | screw terminal of the steering power board | 16 AWG |
| W12, W13 | +12 V bus | 7.5 A fuse, then the lever connector | 18 AWG (the leads of the fuse holder) |
| W14 to W19 | lever connector / ground bus | IN+ / IN- of XL4015 A, XL4015 B and the LM2596 | 18 AWG |
| W26, W27 | XL4015 A (set to 5.1 V) | USB-C screw-terminal adapter in the Raspberry Pi | 18 AWG |
| W28, W29 | XL4015 B (set to 6.0 V) | 6 V terminal of the payload board (the two gimbal servos) | 18 AWG |
| W30, W31 | LM2596 (set to 5.0 V) | 5 V terminal of the payload board (gas sensors, fan, lamp) | 18 AWG |
| W40 | lever connector, through a 47 k resistor | J10 of the payload board (battery voltage) | 22 AWG |

On the bus strips (every screw of a strip is joined by its link bars, so only the room for the wires decides who goes where):

| Strip | Screws toward the front | Screws toward the rear |
|---|---|---|
| +12 V (right-hand strip) | relay 87, 7.5 A fuse, servo fuse, BTS7960 left B+ | BTS7960 right B+ |
| Ground (left-hand strip) | battery -, XL4015 B IN-, 20 A converter IN-, BTS7960 left B- | BTS7960 right B-, relay coil 85, LM2596 IN-, XL4015 A IN- |

Three small things that are not in the model: the **1 A fuse** in W22 next to the relay (that thin wire is otherwise only protected by the 30 A
main fuse), the **1N4007 diode** across the relay coil (band toward blade 86), and the **47 k resistor** soldered into W40 at the lever
connector under heat-shrink, so that the wire up to the deck can never carry more than a third of a milliamp.

### Steering: PCA9685 and the steering power board

Six MG996R can draw 15 A between them when they stall. A PCA9685 board is not made for that: Adafruit's support forum gives about 3 A
for the reverse-polarity transistor behind the supply terminal of such a board and about 8 A for its tracks. So the servo current does not
go through it at all.
The servo leads plug into the **steering power board**, a 40 x 60 mm prototyping board you make:

| On the steering power board | Connect |
|---|---|
| Screw terminal | +6 V and ground from the 20 A converter (W24, W25) |
| Two bus wires, 1.5 mm2 bare copper, on the solder side | one along the six middle pins of J1 to J6 (+6 V), one along their six inner pins (ground), each carried on to its way of the screw terminal. The model draws them on the top face so that they can be seen |
| J1 to J6, three pins each | steering servos FL, ML, RL, FR, MR, RR. Pin toward the middle of the board ground, middle pin +6 V, pin at the board edge signal: the orange or yellow wire of the plug goes to the edge |
| J7, seven pins | pins 1 to 6: the signal pins of J1 to J6, each on a thin insulated wire; pin 7: the ground bus |
| 1000 uF capacitor | across the two bus wires, the stripe (minus) on the ground bus |

| PCA9685 | Goes to |
|---|---|
| VCC, GND, SDA, SCL (header at its end) | the I2C hub: 3.3 V, ground, and the bus of the Raspberry Pi; address 0x40 |
| PWM pins of channels 0 to 5, and one GND pin | J7 pins 1 to 6 and pin 7 of the steering power board (W66, seven jumper wires) |
| V+ screw terminal | nothing: it stays empty |

| Channel | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|
| Steering servo | front left | middle left | rear left | front right | middle right | rear right |
| Header on the steering power board | J1 | J2 | J3 | J4 | J5 | J6 |
| Lead | S1 | S2 | S3 | S4 | S5 | S6 |

Each servo lead is lengthened with a 1000 mm extension and runs through the looms (section 4, step 8).

### Drive board (Arduino Nano)

The pins match the stock `ros_arduino_bridge` firmware used with `diffdrive_arduino`, which gives you the `diff_cont` controller of your launch files.

| Nano pin | Goes to | Header |
|---|---|---|
| D10 / D6 | left BTS7960 RPWM / LPWM | J1 (2 x 4), ribbon W32 |
| D13 | left BTS7960 R_EN and L_EN | J1 |
| D9 / D5 | right BTS7960 RPWM / LPWM | J2 (2 x 4), ribbon W33 |
| D12 | right BTS7960 R_EN and L_EN | J2 |
| 5 V, GND | VCC and GND of both BTS7960 (in J1, J2) and of both encoders (in J3, J4) | |
| D2 / D3 | encoder of the front-left wheel, A / B | J3 (1 x 4), cable E1 |
| A4 / A5 | encoder of the front-right wheel, A / B | J4 (1 x 4), cable E2 |
| USB | Raspberry Pi (W54) | |

The two remaining wires of each ribbon are the current-sense outputs R_IS and L_IS of the driver; the stock firmware does not read them (A0 to A3 are free for them).

### Payload board (ESP32 DevKit V1)

This is the bridge your teleop node already talks to on `/camera_servo_cmd`. The ESP32 is powered from the Raspberry Pi over USB (W55);
the 5 V and 6 V terminals feed only the sensors, the fan, the lamp and the two servos. Do not join the 5 V terminal to the VIN pin of the ESP32.

| Header | Pins | Goes to | ESP32 pin |
|---|---|---|---|
| J1 | 5 V, GND, AO | MQ-4 methane sensor (W34) | GPIO34 through a 10 k / 20 k divider (5 V becomes 3.3 V) |
| J2 | 5 V, GND, AO | MQ-7 carbon monoxide sensor (W35) | GPIO35 through a 10 k / 20 k divider |
| J3 | 5 V, GND, TX, RX | MH-Z19B CO2 sensor (W36) | GPIO16 (RX2) / GPIO17 (TX2) |
| J4 | 3V3, DATA, GND | DHT22 humidity and temperature (W37) | GPIO4, 10 k pull-up to 3.3 V |
| J5 | 3V3, GND, SIG | oxygen sensor (W38) | GPIO32 |
| J6 | signal, 6 V, GND | pan servo (W63) | GPIO18 |
| J7 | signal, 6 V, GND | tilt servo (W64) | GPIO19 |
| J8 | 5 V, GND | fan (W61) | always on |
| J9 | LED +, LED - | lamp (W62) | GPIO23 to the gate of the MOSFET through 100 ohm, 10 k to ground; lamp + from 5 V through 6.8 ohm 2 W |
| J10 | sense, GND | battery voltage (W40, with its 47 k resistor) | GPIO33, 10 k to ground on the board (12.6 V becomes 2.2 V) |

### Raspberry Pi 4

| Pi connector | Goes to |
|---|---|
| USB-C | 5.1 V from XL4015 A through the screw-terminal adapter (W26, W27) |
| USB 2 (lower / upper) | Arduino Nano (W54) / ESP32 (W55) |
| USB 3 (lower) | RPLIDAR adapter (W56); the adapter's own cable goes up through the lid to the scanner (W57) |
| CAMERA | Arducam on a 610 mm ribbon through the slot in the deck front wall (W65) |
| GPIO pins 1, 3, 5, 6 (3.3 V, SDA, SCL, GND) | I2C hub (W58, a 2 x 3 housing over pins 1 to 6; pin 2 stays empty, pin 4 takes the 5 V wire of the receiver) |
| GPIO pins 4, 9, 10 (5 V, GND, GPIO15 = serial receive) | remote control receiver, i-BUS (W67) |

The hub joins four devices on I2C bus 1: the Raspberry Pi, the PCA9685 (0x40, W59), the MPU-6050 in the hull (0x68, W39) and the MLX90640 on
the pan-tilt head (0x33, W60). Drop the bus to 100 kHz if the thermal camera misreads.

### Remote control receiver

The rover is driven in two ways. Your gamepad and the ground station reach it over Wi-Fi: that radio is the one inside the Raspberry Pi,
and it needs nothing added. The second way is a hobby remote control, which works without a laptop and without a network: a FlySky
FS-iA6B receiver (the one sold with the FS-i6 transmitter) sits on foam tape in front of the Raspberry Pi.

| Receiver | Goes to |
|---|---|
| i-BUS SERVO port (three pins: signal, +, -) | W67 to the Raspberry Pi: + to pin 4 (5 V), - to pin 9 (GND), signal to pin 10 (GPIO15, serial receive) |
| The two antenna leads | the printed holder in the front right corner: one tip up the post, one along the arm, so that they are at right angles (W68, W69) |
| CH1 to CH6, i-BUS SENS | nothing |

Why there: the lid over it is plastic (a radio cannot see through the aluminium walls), the Raspberry Pi header is 70 mm from its plug,
and the corner in front of it is the only place on the deck with no board and no cable, so the two antenna tips stand free, 20 mm or
more from the walls and just under the lid.
Why i-BUS and not six servo leads: one lead carries all six channels as serial data (115200 baud, 3.3 V, a 32-byte frame every 7 ms),
and the Raspberry Pi already works out the six steering angles and wheel speeds. A small node reads `/dev/serial0` and publishes the
sticks as `sensor_msgs/Joy`, so your teleop node takes them exactly like the gamepad. Enable the serial port and switch the serial
console off in `raspi-config` first.

Set the failsafe in the transmitter (sticks to centre when the link drops), and let the node also stop the rover when frames stop
arriving. If your receiver is another model, only its footprint and plug change: tell me which one.

### Looms and the cables at a wheel

![Loom at the bogie](images/armo_bot_wiring_bogie.png)

![Cables at a wheel](images/armo_bot_wiring_wheel.png)

![Cables to the pan-tilt head](images/armo_bot_wiring_gimbal.png)

Everything between hull and deck goes through the one slot behind the PCA9685: 27 wires in three rows. The model gives each of them its own
place in the slot (the lane in the note column of the wire list); in the real rover it is enough to keep the bundle loose and to tie it once above the slot.

## 6. Steering: what to command

The steering joints are the six `mid_*_last_cylinder_joint` of the URDF. Angle 0 is straight ahead, positive turns the wheel to the left
(counter-clockwise seen from above), range -90 to +90 degrees. Send 50 Hz pulses; an MG996R takes roughly 500 to 2500 us for its 180 degrees,
so about 11 us per degree round 1500 us. The servos hang upside down, so find the sign and the three pulse widths (-90, 0, +90) of every wheel once and store them.

For a wanted body motion `vx`, `vy` (m/s, forward and to the left) and `w` (rad/s), each wheel at `(x, y)` needs

```
wheel_vx = vx - w * y
wheel_vy = vy + w * x
angle    = atan2(wheel_vy, wheel_vx)        # if beyond +-90 degrees: take off 180 degrees and run that wheel backwards
speed    = hypot(wheel_vx, wheel_vy) / 0.05   # rad/s at the wheel
```

| Wheel | x (m) | y (m) |
|---|---|---|
| front left / right | 0.325 | +0.3147 / -0.3147 |
| middle left / right | -0.0924 | +0.3147 / -0.3147 |
| rear left / right | -0.325 | +0.3147 / -0.3147 |

| Mode | Steering angles | Drive |
|---|---|---|
| Straight, or skid steer as before | all 0 | `diff_cont` unchanged |
| Crab: move in any direction without turning | all six at the direction wanted, -90 to +90 | both sides the same speed |
| Spin on the spot | front left -45.9, front right +45.9, middle left +16.4, middle right -16.4, rear left +45.9, rear right -45.9 | left side back, right side forward (an `angular.z` command to `diff_cont`) |
| Any arc | from the formula above | left and right speed from the formula |

The three motors of a side still share one driver, so they get one speed. That is exact when driving straight and in crab;
in a turn the wheels of a side want different speeds (452 : 328 between corner and middle wheels in a spin on the spot) and the tyres
make up the difference by slipping, so turn slowly. Giving every motor its own driver channel removes that; it is not part of this model.

Stop the wheels before a large change of steering angle on rough ground: turning a loaded wheel on the spot takes about 0.25 N m of the servo's 1.08 N m.

## 7. Numbers the software needs

| Item | Value |
|---|---|
| Wheel radius / track | 0.050 m / 0.6294 m (unchanged) |
| Top speed at 100 rpm | 0.52 m/s |
| Steering joints `mid_*_last_cylinder_joint` | revolute about z through the wheel centre, -1.571 to +1.571 rad (were fixed) |
| Rear rocker joints | -0.279 to 0 rad (16 degrees; was -1.05 to 0 in the URDF) |
| Front bogie joints | -1.047 to 0 rad |
| Pan / tilt | +-1.571 rad / +-1.222 rad |
| PCA9685 (I2C 0x40) channels 0 to 5 | steering servos FL, ML, RL, FR, MR, RR |
| Battery voltage | ESP32 GPIO33: volts at the pin x 5.7 |
| Remote control | i-BUS on `/dev/serial0`, 115200 baud 8N1, 3.3 V |
| Camera optical centre in `camera_sphere_link` | x 0.055, y +0.019, z 0 m |
| Thermal camera in `camera_sphere_link` | x 0.043, y -0.019, z -0.012 m |
| IMU in `base_link` | x 0, y 0, z 0.018 m |
| Size | 750 x 700 x 404 mm |
| Mass, centre of gravity | about 15.1 kg with the wiring (estimate); 19 mm behind centre, 188 mm above ground (worked out before the wiring, which is spread evenly) |
| Static wheel loads | about 25 N front, 29 N middle, 21 N rear per wheel |

To steer in the simulation, each hub-carrier joint of the xacro becomes (left rear shown; the others the same way, `y` negative on the right):

```xml
<joint name="mid_rear_left_last_cylinder_joint" type="revolute">
  <parent link="rear_left_mid_cylinder_link"/>
  <child link="rear_left_last_cylinder_link"/>
  <origin rpy="0 0 0" xyz="-0.1125 0.0636025 -0.07499"/>  <!-- 0.0330525 further out: on the wheel centre -->
  <axis xyz="0 0 1"/>
  <limit effort="1.0" lower="-1.5708" upper="1.5708" velocity="5.0"/>
</joint>
```

and, because the carrier frame has moved onto the wheel centre, the origin of `last_rear_left_wheel_joint` becomes `0 0 0` and the
visual, collision and inertial origins of `rear_left_last_cylinder_link` move 0.0330525 m the other way. This recipe is not run in Gazebo here.

## 8. First power-up

1. With the battery unplugged, check there is no short between the two bus strips, nor between the two bus wires of the steering power board.
2. Set each converter to its voltage on the bench before anything is connected to its output: 5.1 V (XL4015 A), 6.0 V (XL4015 B), 5.0 V (LM2596),
   and 6.0 V on the 20 A converter with its current limit turned fully up.
3. Power up with the wheels off the ground, the two motor drivers unplugged from the bus and no servo plugged in. Check 5.1 V at the USB-C adapter
   of the Pi, 5.0 V and 6.0 V at the two terminals of the payload board, and 6.0 V between the middle and the inner pin of every header of the
   steering power board, the right way round.
4. Check that the Raspberry Pi sees the I2C devices (`i2cdetect -y 1`: 0x33, 0x40, 0x68; the PCA9685 also answers on 0x70) and the three USB devices.
   Bind the receiver to the transmitter (its LED stops blinking), check that frames arrive on `/dev/serial0`, then switch the transmitter off
   and check that the rover would stop.
5. Steering: plug in one servo at a time, send 1500 us to its channel and check that wheel points straight ahead; then find its -90 and +90 pulse widths.
   Watch the cable loop of each wheel over the whole travel.
6. Connect the drivers; run each side forward at low PWM and swap motor leads until all three wheels of a side turn the same way.
7. Check the encoder counts rise when driving forward; swap A and B if they fall.
8. With the pan servo unplugged, turn the head by hand: it must turn smoothly without rocking. If it rocks, the eight screws in the bracket base or
   the four screws of the housing are loose. Then move the gimbal slowly to its limits and confirm nothing touches and no cable pulls tight before
   using the full 0-180 / 20-160 degree range.
9. Read the gas sensors only after they have warmed up (the MQ sensors need some minutes, and a day of burn-in when new), and check the battery
   reading of the ESP32 against a meter.
10. After the first hour of driving go round every screw that sits in a printed part once more (PETG settles a little under a screw),
    and look at the six fork brackets and foot blocks for white stress marks or cracks. Do the same after the first rough ground.

## 9. What was checked, and what the model does not contain

Checked in the model with everything in it, wiring included (689 solids, of them 122 wires and sleeves and 31 bodies of plugs and terminals):
no part overlaps another with the rover standing level and the wheels straight. Every wire was also checked against every solid and every
other wire while it was laid out, with its bend radii, and no wire passes through itself.

The wiring is drawn for that one position. A cable that crosses a joint (the looms at the rocker pivots, the tails at the steered wheels,
the cables to the pan-tilt head) does not move with the joint in the model: its slack is in the cut lengths of the wire list and has to be
tried on the rover, as the assembly steps say. The centre lines of the wires are free-form sketches; they do not follow the parameters of the model.

Checked for the pan turntable of this version:

| Check | Result |
|---|---|
| Overlaps in the whole model with the head at rest, wiring included | none (689 solids) |
| Head swept through pan -90 to +90 degrees and tilt -70 to +70 degrees, 35 poses, its own cables left out | no overlaps |
| Smallest gaps in those poses | bracket to hull roof 4.0 mm; camera lens to the bracket 3.3 mm and to the roof 11.4 mm at full downward tilt; heads of the eight screws in the bracket base to the tilting parts 8.1 mm (socket heads) |
| Running gaps of the turntable | disc to roof 1.0 mm; hub flange to the 49 mm hole 2.5 mm all round; retainer ring to housing 1.5 mm and to the servo case 1.7 mm |
| Flat parts compared with the previous version, outline and holes | only the hull top plate changed; the other 18 are the same |
| Whole model recomputed from its history | no errors, every part in its place, every volume unchanged |
| Wires laid again | two: W63 follows the pan servo down (+23 mm), W37 now passes beside the servo with 1.15 mm to its case; every other wire is where it was |

The turntable is checked for geometry only. How freely it turns depends on the fit of the bearing in the printed housing and on the
printed hub in the bearing (test print, section 2), and nothing here is a stress calculation.

Checked for the printed joints of the version before:

| Check | Result |
|---|---|
| Every insert hole is on the axis of a 3.2 mm screw hole in the plate that lies against it | 164 of 164 |
| Flat parts compared with the version before that, DXF entity by entity | all 19 the same: no plate changed |
| The four corner posts of a box, laid on each other solid on solid | the same part (0 mm3 difference), hull and deck |
| Overlaps with the wheels at -90, -45, 0, +45 and +90 degrees, the two settings where motors meet and the spin setting, each with the rockers level and at both ends of their travel (48 poses, wiring left out) | none |
| Smallest gaps round the printed parts | 0.3 mm between frame pieces (the print gap); 0.5 mm all round between a pivot sleeve and the 13 mm hole of the rocker plate that turns round it, as with the steel sleeve before (if a sleeve prints oversize, sand it to 12.0 mm); 0.85 mm from a rocker spacer to an arm loom, which is tied to the same rocker; 2.7 mm from the battery lead W01 to a floor rail, after W01 was moved 3 mm |
| The model rebuilt with other values (legs 6 mm, rails parted elsewhere, 4.0 mm insert holes, 54 mm bracket, 11 mm spacers) | no errors, no overlaps; then put back |

Checked before the wiring was added, for the mechanics alone: no part overlaps another in 110 poses that combine every steering angle
(all wheels together from -90 to +90 degrees, the wheels of a side turned against each other, the spin setting) with the rockers level and
at the ends of their travel, nor in 25 gimbal poses. The closest two moving groups come is 11.5 mm (a rear motor turned forward against a
middle motor turned back, rear rocker fully down); that is why the rear rockers stop at 16 degrees and the encoders sit on the front motors.
A bogie plate passes 11 mm under the rear rocker. Inside a steering head the running gaps are 2.0 mm (fork top plate to clamp ring),
1.7 mm (retainer ring to servo case) and 1.5 mm (retainer ring to housing).

Not in the model: screws, nuts, washers and the heat-set inserts (their holes and counts are), the 1 A fuse, the relay diode and the
divider resistor named in section 5, cable ties. Nothing is checked for stress, and the circuit is not simulated: the wire sizes and fuses
follow the currents in section 5. The printed joints are sized by rule (5 mm legs, filled corners, inserts on the plate side), and
nothing printed has been load-tested: that is step 10 of the first power-up.
The fit of the bearing in the printed parts needs the test print of section 2. Clone-board hole patterns are nominal, as listed in section 1;
the three prototyping boards are yours to lay out, only their connectors and their place on the tray are fixed here.
