' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses JInteger ImageUnifierCell

Type ImageUnifierProperties Extends JObject
    Field rows_ImageUnifierProperties:JInteger
    Field columns_ImageUnifierProperties:JInteger
    Field imageUnifierCell_ImageUnifierProperties_t:ImageUnifierCell
    

    Method jinit_ImageUnifierProperties:ImageUnifierProperties()
        Return Self
    End Method
    

    Method getWidth:Int()
        Return (Self.getColumns().intValue() * Self.getImageUnifierCell().getWidth().intValue())
    End Method
    

    Method getHeight:Int()
        Return (Self.getRows().intValue() * Self.getImageUnifierCell().getHeight().intValue())
    End Method
    

    Method getRows:JInteger()
        Return Self.rows_ImageUnifierProperties
    End Method
    

    Method setRows(rows:JInteger)
        Self.rows_ImageUnifierProperties = rows
    End Method
    

    Method getColumns:JInteger()
        Return Self.columns_ImageUnifierProperties
    End Method
    

    Method setColumns(columns:JInteger)
        Self.columns_ImageUnifierProperties = columns
    End Method
    

    Method getImageUnifierCell:ImageUnifierCell()
        Return Self.imageUnifierCell_ImageUnifierProperties_t
    End Method
    

    Method setImageUnifierCell(imageUnifierCell_l:ImageUnifierCell)
        Self.imageUnifierCell_ImageUnifierProperties_t = imageUnifierCell_l
    End Method
End Type

Type ImageUnifierProperties_S
    Global jinst:ImageUnifierProperties_S

    Function jc:ImageUnifierProperties_S()
        If jinst = Null Then
            jinst = New ImageUnifierProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

