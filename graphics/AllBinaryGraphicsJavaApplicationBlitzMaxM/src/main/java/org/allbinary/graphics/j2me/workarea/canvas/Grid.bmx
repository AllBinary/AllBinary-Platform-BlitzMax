' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.canvas
' juses GPoint

Type Grid Extends JObject
    Field grid:GPoint
    Field isGridOn_f:Int
    Field isGridPossible_f:Int
    Field zoom_Grid:Int
    Field isChanged:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Grid()
        Self.isGridOn_f = True
        Self.isGridPossible_f = False
        Self.zoom_Grid = 3
        Self.isChanged = True
    End Method
    

    Method jinit_Grid:Grid()
        Self.jfields_Grid()
        Return Self
    End Method
    

    Method jinit_Grid:Grid(grid_l:Grid)
        Self.jfields_Grid()
        Self.grid = grid_l.grid
        Self.showGrid(grid_l.isGridOn_f)
        Self.isGridPossible_f = grid_l.isGridPossible_f
        Self.setZoom(grid_l.getZoom())
        Return Self
    End Method
    

    Method isGridOn:Int()
        Return Self.isGridOn_f
    End Method
    

    Method isGridPossible:Int()
        Return Self.isGridPossible_f
    End Method
    

    Method getGrid:GPoint()
        Return Self.grid
    End Method
    

    Method getZoom:Int()
        Return Self.zoom_Grid
    End Method
    

    Method showGrid(value:Int)
        Self.isGridOn_f = value
    End Method
    

    Method setZoom(zoom:Int)
        Self.zoom_Grid = zoom
        If Self.zoom_Grid < 1 Then
            zoom = 1
        End If
        Self.isChanged = True
    End Method
End Type

Type Grid_S
    Global jinst:Grid_S

    Function jc:Grid_S()
        If jinst = Null Then
            jinst = New Grid_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

