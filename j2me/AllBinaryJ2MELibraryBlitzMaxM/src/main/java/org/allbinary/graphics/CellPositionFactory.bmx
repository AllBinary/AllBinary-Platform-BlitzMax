' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses LogUtil CellPosition CommonStrings StringMaker Exception

Type CellPositionFactory Extends JObject
    Field logUtil_t:LogUtil
    Field NONE:CellPosition
    Field cellPositionArray_CellPositionFactory:CellPosition[][]
    Field columns_CellPositionFactory:Int
    Field rows_CellPositionFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CellPositionFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.NONE = New CellPosition.jinit_CellPosition(-1, -1, -1, -1)
        Self.cellPositionArray_CellPositionFactory = CellPositionFactory_S.jnewArray2_CellPosition(0, 0)
    End Method
    

    Method jinit_CellPositionFactory:CellPositionFactory()
        Self.jfields_CellPositionFactory()
        Return Self
    End Method
    

    Method init(columns:Int, rows:Int)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Init: columns: ")
        stringBuffer.appendint(columns)
        stringBuffer.append(" rows: ")
        stringBuffer.appendint(rows)
        Self.logUtil_t.putF(stringBuffer.toString(), Self, commonStrings_l.INIT)
        Self.cellPositionArray_CellPositionFactory = CellPositionFactory_S.jnewArray2_CellPosition(columns, rows)
        Self.columns_CellPositionFactory = columns
        Self.rows_CellPositionFactory = rows
        If 1 Then
            Local column:Int = 0
            #jl1
            While column < columns
            If 1 Then
                Local row:Int = 0
                #jl2
                While row < rows
                Self.createInstance(column, row)
                    row :+ 1
                Wend
            End If
                column :+ 1
            Wend
        End If
    End Method
    

    Method getInstanceColRow:CellPosition(i_column:Int, i_row:Int)
        Try
            Return Self.cellPositionArray_CellPositionFactory[i_column][i_row]
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(New StringMaker.jinit_StringMaker().append("columns: ").appendint(Self.getColumns()).append(" rows: ").appendint(Self.getRows()).append(" col: ").appendint(i_column).append(" row: ").appendint(i_row).toString(), Self, commonStrings_l.GET_INSTANCE, e)
            Return Self.NONE
        End Try
        Return Null
    End Method
    

    Method createInstance:CellPosition(i_column:Int, i_row:Int)
        Local cellPositionCanBeNull:CellPosition = Self.cellPositionArray_CellPositionFactory[i_column][i_row]
        If cellPositionCanBeNull = Null Then
            cellPositionCanBeNull = New CellPosition.jinit_CellPosition(i_column, i_row, Self.columns_CellPositionFactory, Self.rows_CellPositionFactory)
            Self.cellPositionArray_CellPositionFactory[i_column][i_row] = cellPositionCanBeNull
        End If
        Return cellPositionCanBeNull
    End Method
    

    Method getColumns:Int()
        Return Self.columns_CellPositionFactory
    End Method
    

    Method getRows:Int()
        Return Self.rows_CellPositionFactory
    End Method
End Type

Type CellPositionFactory_S
    Global jinst:CellPositionFactory_S
    Field SINGLETON:CellPositionFactory

    Function jc:CellPositionFactory_S()
        If jinst = Null Then
            jinst = New CellPositionFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New CellPositionFactory.jinit_CellPositionFactory()
    End Method

    Function jnewArray2_CellPosition:CellPosition[][](a:Int, b:Int)
        Local result:CellPosition[][] = New CellPosition[][a]
        For Local i:Int = 0 Until a
            result[i] = New CellPosition[b]
        Next
        Return result
    End Function
    

    Function getInstance:CellPositionFactory()
        Return CellPositionFactory_S.jc().SINGLETON
    End Function
End Type

