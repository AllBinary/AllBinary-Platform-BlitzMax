' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses JInteger

Type ImageUnifierCell Extends JObject
    Field width_ImageUnifierCell:JInteger
    Field height_ImageUnifierCell:JInteger
    

    Method jinit_ImageUnifierCell:ImageUnifierCell(width:JInteger, height:JInteger)
        Self.setWidth(width)
        Self.setHeight(height)
        Return Self
    End Method
    

    Method getWidth:JInteger()
        Return Self.width_ImageUnifierCell
    End Method
    

    Method setWidth(width:JInteger)
        Self.width_ImageUnifierCell = width
    End Method
    

    Method getHeight:JInteger()
        Return Self.height_ImageUnifierCell
    End Method
    

    Method setHeight(height:JInteger)
        Self.height_ImageUnifierCell = height
    End Method
End Type

Type ImageUnifierCell_S
    Global jinst:ImageUnifierCell_S

    Function jc:ImageUnifierCell_S()
        If jinst = Null Then
            jinst = New ImageUnifierCell_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

