import usv;
import std.stdio;

void main() {
	writeln("USV Format Examples");
	
	// Separator constants
	enum unitSep = '\u001F';   // Unit Separator ␟
	enum recordSep = '\u001E'; // Record Separator ␞
	enum groupSep = '\u001D';  // Group Separator ␝
	enum fileSep = '\u001C';   // File Separator ␜
	
	// 1D USV literal: Units separated by unit separator
	string units1d = "apple" ~ unitSep ~ "banana" ~ unitSep ~ "cherry";
	writeln("1D USV literal: ", units1d);
	
	// 2D USV literal: Records of units separated by record separator
	string records2d = 
	"name" ~ unitSep ~ "value" ~ recordSep ~
	"item1" ~ unitSep ~ "100" ~ recordSep ~
	"item2" ~ unitSep ~ "200";
	writeln("2D USV literal: ", records2d);
	
	// 3D USV literal: Groups of records separated by group separator
	string groups3d = 
	"type" ~ unitSep ~ "count" ~ recordSep ~
	"fruit" ~ unitSep ~ "5" ~ recordSep ~
	"veg" ~ unitSep ~ "3" ~ groupSep ~
	"name" ~ unitSep ~ "size" ~ recordSep ~
	"box1" ~ unitSep ~ "large" ~ recordSep ~
	"box2" ~ unitSep ~ "small";
	writeln("3D USV literal: ", groups3d);
	
	// 4D USV literal: Files of groups separated by file separator
	string files4d = 
	"id" ~ unitSep ~ "desc" ~ recordSep ~
	"001" ~ unitSep ~ "first" ~ groupSep ~
	"code" ~ unitSep ~ "info" ~ recordSep ~
	"A" ~ unitSep ~ "alpha" ~ recordSep ~
	"B" ~ unitSep ~ "beta" ~ fileSep ~
	"title" ~ unitSep ~ "content" ~ recordSep ~
	"doc1" ~ unitSep ~ "text1" ~ groupSep ~
	"title2" ~ unitSep ~ "content2" ~ recordSep ~
	"doc2" ~ unitSep ~ "text2";
	writeln("4D USV literal: ", files4d);
}