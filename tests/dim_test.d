import usv;
import std.stdio;

void main() {
	writeln("Dimension Tests:");
	
	writeln("dim!(int[]): ", dim!(int[]));
	writeln("dim!(int[][]): ", dim!(int[][]));
	writeln("dim!(int[10][10]): ", dim!(int[10][10]));
	writeln("dim!(string[]): ", dim!(string[]));
	writeln("dim!(string[][]): ", dim!(string[][]));
	writeln("dim!(string[][][]): ", dim!(string[][][]));
	writeln("dim!(string[][][][]): ", dim!(string[][][][]));
	
	writeln("isvoid!void: ", isvoid!void);
	writeln("isvoid!(int): ", isvoid!int);
	
	writeln("isnotstructure!(int): ", isnotstructure!(int));
	writeln("isnotstructure!(string): ", isnotstructure!(string));
}