' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses Paintable LogUtil TouchButtonLocationHelper BasicColor CommonStrings Exception CellPositionFactory CommonButtons TouchButton BasicTouchInputFactory TouchButtonBlankResource Graphics

Type TouchButtonsMappingPaintable Extends Paintable
    Field logUtil_t:LogUtil
    Field foregroundColor:Int
    Field paintableTable_TouchButtonsMappingPaintable:Paintable[][]
    Field touchButtonLocationHelper_TouchButtonsMappingPaintable_t:TouchButtonLocationHelper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TouchButtonsMappingPaintable()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.paintableTable_TouchButtonsMappingPaintable = TouchButtonsMappingPaintable_S.jnewArray2_Paintable(0, 0)
        Self.touchButtonLocationHelper_TouchButtonsMappingPaintable_t = New TouchButtonLocationHelper.jinit_TouchButtonLocationHelper()
    End Method
    

    Method jinit_TouchButtonsMappingPaintable:TouchButtonsMappingPaintable(basicColor_l:BasicColor)
        Self.jinit_Paintable()
        Self.jfields_TouchButtonsMappingPaintable()
        Self.foregroundColor = basicColor_l.intValue()
        Self.init()
        Return Self
    End Method
    

    Method init()
        Try
            Self.paintableTable_TouchButtonsMappingPaintable = Self.createPaintableTable()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, "updateRectangle", e)
        End Try
    End Method
    

    Method createPaintableTable:Paintable[][]()
        Local totalColumns:Int = Self.touchButtonLocationHelper_TouchButtonsMappingPaintable_t.getTotalColumns()
        Local totalRows:Int = Self.touchButtonLocationHelper_TouchButtonsMappingPaintable_t.getTotalRows()
        Local paintableTable:Paintable[][] = TouchButtonsMappingPaintable_S.jnewArray2_Paintable(totalColumns, totalRows)
        Local cellPositionFactory_l:CellPositionFactory = CellPositionFactory_S.getInstance()
        Local commonButtons_l:CommonButtons = CommonButtons_S.getInstance()
        If 1 Then
            Local index:Int = totalColumns - 1
            #jl1
            While index >= 0
            If 1 Then
                Local rowIndex:Int = totalRows - 1
                #jl2
                While rowIndex >= 0
                Local jhaN70487:TouchButtonInput = BasicTouchInputFactory_S.getInstance().NONE; Local jhaN70511:TouchButtonResource = TouchButtonBlankResource_S.getInstance(); Local jhaN70543:CellPosition = cellPositionFactory_l.getInstanceColRow(index, rowIndex); Local jhaN70578:Int = Self.touchButtonLocationHelper_TouchButtonsMappingPaintable_t.getColumnsRemainderHalf(); Self.paintableTable_TouchButtonsMappingPaintable[index][rowIndex] = TouchButton_S.createButton(jhaN70487, jhaN70511, commonButtons_l.NORMAL_BUTTON, jhaN70543, jhaN70578, Self.touchButtonLocationHelper_TouchButtonsMappingPaintable_t.getRowsRemainderHalf())
                    rowIndex :- 1
                Wend
            End If
                index :- 1
            Wend
        End If
        Return paintableTable
    End Method
    

    Method paint(graphics_l:Graphics)
        Local totalColumns:Int = Self.touchButtonLocationHelper_TouchButtonsMappingPaintable_t.getTotalColumns()
        Local totalRows:Int = Self.touchButtonLocationHelper_TouchButtonsMappingPaintable_t.getTotalRows()
        If 1 Then
            Local index:Int = totalColumns - 1
            #jl3
            While index >= 0
            If 1 Then
                Local rowIndex:Int = totalRows - 1
                #jl4
                While rowIndex >= 0
                Self.paintableTable_TouchButtonsMappingPaintable[index][rowIndex].paint(graphics_l)
                    rowIndex :- 1
                Wend
            End If
                index :- 1
            Wend
        End If
    End Method
End Type

Type TouchButtonsMappingPaintable_S
    Global jinst:TouchButtonsMappingPaintable_S

    Function jc:TouchButtonsMappingPaintable_S()
        If jinst = Null Then
            jinst = New TouchButtonsMappingPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method

    Function jnewArray2_Paintable:Paintable[][](a:Int, b:Int)
        Local result:Paintable[][] = New Paintable[][a]
        For Local i:Int = 0 Until a
            result[i] = New Paintable[b]
        Next
        Return result
    End Function
End Type

