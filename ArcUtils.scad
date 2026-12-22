/*
	Arc utils

	   .    <
	  /      |
	 (       | arc_w
	  \      |
	   '    <

	 ^-^
	arc_h
*/
use <Assertions.scad>;

/*****************************************************************************/
function ArcRadius( arc_h, arc_w, debug_prefix="" ) =
let(dptest=EmptyDebugPrefixWarning("ArcRadius",debug_prefix))
assert(is_num(arc_h) && arc_h>0,str(debug_prefix,":arc_h (",arc_h,") must be a positive number"))
assert(is_num(arc_w) && arc_w>0,str(debug_prefix,":arc_w (",arc_w,") must be a positive number"))
assert(arc_h<arc_w/2,str(debug_prefix,":arc_h (",arc_h,") must be less than half of arc_w (",arc_w,")"))
/*
	(R-H)^2 + (W/2)^2 = R^2
	R^2 + H^2 - 2*R*H + (W/2)^2 = R^2
		H^2 - 2*R*H + (W/2)^2 = 0
		H^2        + (W/2)^2 = 2*R*H
		(H^2       + (W/2)^2)/H = 2*R
	R =  (H^2      + (W/2)^2)/(H*2)
*/
(arc_h^2 + (arc_w/2)^2) / (arc_h*2);

/*****************************************************************************/
function ArcAngle( arc_h, arc_w, arc_r=undef, debug_prefix="" ) =
let(dptest=EmptyDebugPrefixWarning("ArcAngle",debug_prefix))
let(R=(is_undef(arc_r) ? ArcRadius(arc_h,arc_w,debug_prefix) : arc_r))
2*acos((R-arc_h)/R);

/*****************************************************************************/
// Return [ ArcAngle/2, radius ]
function ArcParams( arc_w, arc_h=undef, arc_a=undef, arc_r=undef, debug_prefix="" ) =
let(dptest=EmptyDebugPrefixWarning("ArcParams",debug_prefix))
assert(is_num(arc_w) && arc_w>0,str(debug_prefix,":arc_w (",arc_w,") must be a positive number"))
assert(is_undef(arc_a) || is_num(arc_a) && arc_a>0,
	str(debug_prefix,":arc_a (",arc_a,") must be undef or a positive number"))
let(ha=is_undef(arc_a) ? ArcAngle(arc_h,arc_w,arc_r,debug_prefix)/2 : arc_a/2)
[
	ha, (arc_w/2)/sin(ha)
];

/*****************************************************************************/
// Return [ floor( ArcAngle/2 ), radius ]
function ArcLoopParams( arc_h, arc_w, arc_r=undef, debug_prefix="" ) =
let(dptest=EmptyDebugPrefixWarning("ArcLoopParams",debug_prefix))
let(ha=floor(ArcAngle(arc_h,arc_w,arc_r,debug_prefix)/2))
[
	ha, (arc_w/2)/sin(ha)
];
