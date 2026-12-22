' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses V StringMaker CommonSeps

Type CellPosition Extends V
    Field id_CellPosition:Int
    Field column_CellPosition:Int
    Field row_CellPosition:Int
    

    Method jinit_CellPosition:CellPosition(column:Int, row:Int, columns:Int, rows:Int)
        Self.jinit_V()
        Self.column_CellPosition = column
        Self.row_CellPosition = row
        Self.id_CellPosition = (row * columns) + column
        Return Self
    End Method
    

    Method getColumn:Int()
        Return Self.column_CellPosition
    End Method
    

    Method getRow:Int()
        Return Self.row_CellPosition
    End Method
    

    Method toString:String()
        Local jhaN66731:Int = Self.getColumn(); Return CellPosition_S.toStringColRow(jhaN66731, Self.getRow())
    End Method
    

    Method getId:Int()
        Return Self.id_CellPosition
    End Method
End Type

Type CellPosition_S
    Global jinst:CellPosition_S

    Function jc:CellPosition_S()
        If jinst = Null Then
            jinst = New CellPosition_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function toStringCellPosition:String(basicGeographicMapCellPosition:CellPosition)
        Local jhaN66810:Int = basicGeographicMapCellPosition.getColumn(); Return CellPosition_S.toStringColRow(jhaN66810, basicGeographicMapCellPosition.getRow())
    End Function
    

    Function toStringColRow:String(i_column:Int, i_row:Int)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        stringBuffer.append(commonSeps_l.PARENTHESIS_OPEN)
        stringBuffer.appendint(i_column)
        stringBuffer.append(commonSeps_l.COMMA)
        stringBuffer.appendint(i_row)
        stringBuffer.append(commonSeps_l.PARENTHESIS_CLOSE)
        Return stringBuffer.toString()
    End Function
End Type

