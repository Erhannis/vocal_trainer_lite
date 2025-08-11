/**
Run get_deps.sh to clone dependencies into a linked folder in your home directory.
*/

use <deps.link/BOSL/nema_steppers.scad>
use <deps.link/BOSL/joiners.scad>
use <deps.link/BOSL/shapes.scad>
use <deps.link/erhannisScad/misc.scad>
use <deps.link/erhannisScad/auto_lid.scad>
use <deps.link/scadFluidics/common.scad>
use <deps.link/quickfitPlate/blank_plate.scad>
use <deps.link/getriebe/Getriebe.scad>
use <deps.link/gearbox/gearbox.scad>

$FOREVER = 1000;
DUMMY = false;
$fn = DUMMY ? 10 : 60;


ID = 10;
WIDTH = 20;
WALL = 3;
SZ = 50;
STICKOUT = WIDTH;

HOLES = [0, 0.5, 1, 2, 3, 4, 5, 8, 10];

module Core() {
  hull() {
    cmirror([1,0,0]) tx((WIDTH/2)-(ID/2)) cylinder(d=ID,h=SZ);
    tz(SZ+STICKOUT) cylinder(d=0.001,h=0.001);
  }
}

for (i = [0:len(HOLES)-1]) {
  ty(i*(ID+WALL*2+5)) difference() {
    minkowski() {
      Core();
      cylinder(d=2*WALL,h=0.001);
    }
    Core();
    cylinder(d=HOLES[i],h=$FOREVER,center=true);
  }
}