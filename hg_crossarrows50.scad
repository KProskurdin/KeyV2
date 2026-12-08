// the point of this file is to be a sort of DSL for constructing keycaps.
// when you create a method chain you are just changing the parameters
// key.scad uses, it doesn't generate anything itself until the end. This
// lets it remain easy to use key.scad like before (except without key profiles)
// without having to rely on this file. Unfortunately that means setting tons of
// special variables, but that's a limitation of SCAD we have to work around

include <./includes.scad>


module mhglayout(list, profile="dcs", legends=undef, front_legends=undef, row_sculpting_offset=0, row_override=undef, column_sculpt_profile="2hands", column_override=undef) {
  for (row = [0:len(list)-1]){
    /* echo("**ROW**:", row); */
    row_length = len(list[row]);

    for(column = column_override ? column_override : [0:len(list[row])-1]) {
      row_sculpting = (row_override != undef ? row_override : row) + row_sculpting_offset;
      key_length = list[row][column];
      column_value = double_sculpted_column(column, row_length, column_sculpt_profile);
      column_distance = abs_sum([for (x = [0 : column]) list[row][x]]);

      /* echo("\t**COLUMN**", "column_value", column_value, "column_distance", column_distance); */

      // supports negative values for nonexistent keys
      if (key_length >= 1) {
        translate_u(column_distance - (key_length/2), -row) {

          key_profile(profile, row_sculpting, column_value) u(key_length) 
             legend(legends[row][column][0][0], legends[row][column][0][1] ? legends[row][column][0][1] : [0,0], legends[row][column][0][2] ? legends[row][column][0][2] : undef)
             legend(legends[row][column][1][0], legends[row][column][1][1] ? legends[row][column][1][1] : [0,0], legends[row][column][1][2] ? legends[row][column][1][2] : undef) 
             legend(legends[row][column][2][0], legends[row][column][2][1] ? legends[row][column][2][1] : [0,0], legends[row][column][2][2] ? legends[row][column][2][2] : undef) 
             legend(legends[row][column][3][0], legends[row][column][3][1] ? legends[row][column][3][1] : [0,0], legends[row][column][3][2] ? legends[row][column][3][2] : undef) 
            cherry() { // (row+4) % 5 + 1
          $row = row;
          $column = column;
          // homing bump on F and J for touch typing
          $key_bump = legends[row][column][0][0] == "f" || legends[row][column][0][0] == "j";
            if (key_length == 6.25) {
              spacebar() {
                if ($children) {
                  children();
                } else {
                  key();
                }
              }
            } else if (key_length == 2.25) {
              lshift() {
                if ($children) {
                  children();
                } else {
                  key();
                }
              }
            } else if (key_length == 2) {
              backspace() {
                if ($children) {
                  children();
                } else {
                  key();
                }
              }
            } else if (key_length == 2.75) {
              rshift() {
                if ($children) {
                  children();
                } else {
                  key();
                }
              }
            } else {
              {
                if ($children) {
                  children();
                } else {
                  key();
                }
              }
            }
          }
        }
      }
    }
  }
}


hg_layout = [
  [1,1,1,1,1,1,1,1,1,1,1,1,1,1],
  [1.25,1,1,1,1,1,1,1,1,1,1,1,1.75],
  [1.75,1,1,1,1,1,1,1,1,1,1,1,1.25],
  [1.25,1.25,1.25,1,2.25,1,1,1,1,1,1]
];

hg_legends = [
  [
    [
        ["esc", [-0.5,-1]], ["", [-1, -1]],
        ["`~", [-1,1]],  ["", [1, 1]]
    ],
    [
        ["q", [-1,-1]], ["", [-1, -1]],
        ["1", [-1,1]],  ["F1", [1, 1.1], 2.5]
    ], 
    [
        ["w", [-1,-1]], ["", [-1, -1]],
        ["2", [-1,1]],  ["F2", [1, 1.1], 2.5]
    ], 
    [
        ["e", [-1,-1]], ["", [-1, -1]],
        ["3", [-1,1]],  ["F3", [1, 1.1], 2.5]
    ],
    [
        ["r", [-1,-1]], ["", [-1, -1]],
        ["4", [-1,1]],  ["F4", [1, 1.1], 2.5]
    ],
    [
        ["t", [-1,-1]], ["", [-1, -1]],
        ["5", [-1,1]],  ["F5", [1, 1.1], 2.5]
    ],
    [
        ["y", [-1,-1]], ["", [-1, -1]],
        ["6", [-1,1]],  ["F6", [1, 1.1], 2.5]
    ],
    [
        ["u", [-1,-1]], ["", [-1, -1]],
        ["7", [-1,1]],  ["F7", [1, 1.1], 2.5]
    ],
    [
        ["i", [-1,-1]], ["", [-1, -1]],
        ["8", [-1,1]],  ["F8", [1, 1.1], 2.5]
    ],
    [
        ["o", [-1,-1]], ["", [-1, -1]],
        ["9", [-1,1]],  ["F9", [1, 1.1], 2.5]
    ],
    [
        ["p", [-1,-1]], ["", [-1, -1]],
        ["0", [-1,1]],  ["F10", [0.7, 1.1], 2.5]
    ],
    [
        ["[", [-1,-1]], ["", [-1, -1]],
        ["-", [-1,1]],  ["F11", [0.7, 1.1], 2.5]
    ],
    [
        ["]", [-1,-1]], ["", [-1, -1]],
        ["=", [-1,1]],  ["F12", [0.7, 1.1], 2.5]
    ],
    [
        ["⌫", [0,0], 5]
    ]
  ],
  [[["tab"]], [["a"]], [["s"]], [["d"]], [["f"]], [["g"]], [["h"]], [["j"]], [["k"]], [["l"]], [[";"]], [["'"]], [["enter"]]],
  [
    [["shift"]],
    [
        ["z", [-1,-1]], ["", [-1, -1]],
        ["", [-1,1]],  ["☼", [1, 1], 5]
    ],
    [["x"]],
    [
        ["c", [-1,-1]], ["", [-1, -1]],
        ["", [-1,1]],  ["☼-", [0.7, 1], 4]
    ],
    [
        ["v", [-1,-1]], ["", [-1, -1]],
        ["", [-1,1]],  ["☼+", [0.7, 1], 4]
    ],
    [
        ["b", [-1,-1]], ["", [-1, -1]],
        ["", [-1,1]],  ["⌘", [1, 1], 4]
    ],
    [
        ["n", [-1,-1]], ["", [-1, -1]],
        ["", [-1,1]],  ["❖", [1, 1], 4]
    ],
    [["m"]],
    [[","]],
    [["."]],
    [["/"]],
    [
        ["↑", [0,0], 5]
    ],
    [["shift"]]
  ],
  [
    [["win"]],
    [["alt"]],
    [["ctrl"]],
    [["fn1"]],
    [[""]],
    [["fn2"]],
    [["win"]],
    [["alt"]],
    [["←", [0,0], 5]],
    [["↓", [0,0], 5]],
    [["→", [0,0], 5]] ],
];

module hg_default(profile) {
  mhglayout(hg_layout, profile, hg_legends, row_sculpting_offset=1) children();
}


/*
"dcs"
"oem"
"dsa"
"dss"
"sa"
"asa"
"g20"
"hipro"
"grid"
"typewriter"
"hexagon"
"octagon"
"cherry"
"mt3"
"disable"
*/

$font_size = 3;
hg_default("cherry") key();