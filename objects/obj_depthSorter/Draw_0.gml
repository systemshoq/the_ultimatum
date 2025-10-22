// Resize Grid
var _instancesNumeber = instance_number(obj_depthObj_parent);
var _depthGrid = ds_depthGrid;

ds_grid_resize(_depthGrid, 2, _instancesNumeber);

// Add instances to the grid 
var yy = 0;
with (obj_depthObj_parent) {
	_depthGrid[# 0, yy] = id;
	_depthGrid[# 1, yy] = y;
	yy++;
}

// Sort grid in ascending order
ds_grid_sort(_depthGrid, 1, true);

