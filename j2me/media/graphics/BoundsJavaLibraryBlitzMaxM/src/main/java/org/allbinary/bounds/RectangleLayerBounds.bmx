' Generated Code Do Not Modify
' package org.allbinary.bounds
' juses LayerBounds Rectangle BoundsVisitorInterface

Type RectangleLayerBounds Extends LayerBounds
    

    Method jinit_RectangleLayerBounds:RectangleLayerBounds(rectangle_l:Rectangle)
        Self.jinit_LayerBounds(rectangle_l)
        Return Self
    End Method
    

    Method visit(boundsVisitorInterface_l:BoundsVisitorInterface)
        If boundsVisitorInterface_l.getX() > Self.rectangle_t.getMaxX() Then
            boundsVisitorInterface_l.maxX()
        End If
        If boundsVisitorInterface_l.getY() > Self.rectangle_t.getMaxY() Then
            boundsVisitorInterface_l.maxY()
        End If
        If boundsVisitorInterface_l.getX() < Self.rectangle_t.getPoint().getX() Then
            boundsVisitorInterface_l.minX()
        End If
        If boundsVisitorInterface_l.getY() < Self.rectangle_t.getPoint().getY() Then
            boundsVisitorInterface_l.minY()
        End If
    End Method
End Type

Type RectangleLayerBounds_S
    Global jinst:RectangleLayerBounds_S

    Function jc:RectangleLayerBounds_S()
        If jinst = Null Then
            jinst = New RectangleLayerBounds_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

