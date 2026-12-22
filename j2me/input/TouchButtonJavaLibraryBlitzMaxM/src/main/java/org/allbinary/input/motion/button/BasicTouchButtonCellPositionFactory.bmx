' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses LogUtil CommonStrings CellPosition TouchButtonLocationHelper CellPositionFactory

Type BasicTouchButtonCellPositionFactory Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_BasicTouchButtonCellPositionFactory_t:CommonStrings
    Field TOP_RIGHT:CellPosition
    Field TOP_LEFT:CellPosition
    Field SECOND_FROM_TOP_LEFT:CellPosition
    Field SECOND_FROM_TOP_RIGHT:CellPosition
    Field TOP_SECOND_FROM_LEFT:CellPosition
    Field TOP_SECOND_FROM_RIGHT:CellPosition
    Field BOTTOM_RIGHT:CellPosition
    Field BOTTOM_SECOND_FROM_RIGHT:CellPosition
    Field SECOND_FROM_BOTTOM_RIGHT:CellPosition
    Field THIRD_FROM_BOTTOM_RIGHT:CellPosition
    Field FOURTH_FROM_BOTTOM_RIGHT:CellPosition
    Field SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT:CellPosition
    Field SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT:CellPosition
    Field SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT:CellPosition
    Field BOTTOM_THIRD_FROM_RIGHT:CellPosition
    Field BOTTOM_FOURTH_FROM_RIGHT:CellPosition
    Field BOTTOM_SECOND_FROM_LEFT:CellPosition
    Field SECOND_FROM_BOTTOM_LEFT:CellPosition
    Field THIRD_FROM_BOTTOM_LEFT:CellPosition
    Field BOTTOM_LEFT:CellPosition
    Field SECOND_FROM_BOTTOM_SECOND_FROM_LEFT:CellPosition

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicTouchButtonCellPositionFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_BasicTouchButtonCellPositionFactory_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_BasicTouchButtonCellPositionFactory:BasicTouchButtonCellPositionFactory()
        Self.jfields_BasicTouchButtonCellPositionFactory()
        Self.logUtil_t.putF(Self.commonStrings_BasicTouchButtonCellPositionFactory_t.START, Self, Self.commonStrings_BasicTouchButtonCellPositionFactory_t.CONSTRUCTOR_t)
        Local touchButtonLocationHelper_l:TouchButtonLocationHelper = New TouchButtonLocationHelper.jinit_TouchButtonLocationHelper()
        Local cellPositionFactory_l:CellPositionFactory = CellPositionFactory_S.getInstance()
        Local jhaN68613:Int = touchButtonLocationHelper_l.getTotalColumns(); cellPositionFactory_l.init(jhaN68613, touchButtonLocationHelper_l.getTotalRows())
        Self.TOP_LEFT = cellPositionFactory_l.getInstanceColRow(0, 0)
        Self.TOP_RIGHT = cellPositionFactory_l.getInstanceColRow(touchButtonLocationHelper_l.getTotalColumns() - 1, 0)
        Self.BOTTOM_LEFT = cellPositionFactory_l.getInstanceColRow(0, touchButtonLocationHelper_l.getTotalRows() - 1)
        Local jhaN68866:Int = touchButtonLocationHelper_l.getTotalColumns() - 1; Self.BOTTOM_RIGHT = cellPositionFactory_l.getInstanceColRow(jhaN68866, touchButtonLocationHelper_l.getTotalRows() - 1)
        Local jhaN68955:Int = touchButtonLocationHelper_l.getTotalColumns() - 2; Self.BOTTOM_SECOND_FROM_RIGHT = cellPositionFactory_l.getInstanceColRow(jhaN68955, touchButtonLocationHelper_l.getTotalRows() - 1)
        Local jhaN69044:Int = touchButtonLocationHelper_l.getTotalColumns() - 1; Self.SECOND_FROM_BOTTOM_RIGHT = cellPositionFactory_l.getInstanceColRow(jhaN69044, touchButtonLocationHelper_l.getTotalRows() - 2)
        Local jhaN69133:Int = touchButtonLocationHelper_l.getTotalColumns() - 2; Self.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT = cellPositionFactory_l.getInstanceColRow(jhaN69133, touchButtonLocationHelper_l.getTotalRows() - 2)
        Self.BOTTOM_SECOND_FROM_LEFT = cellPositionFactory_l.getInstanceColRow(1, touchButtonLocationHelper_l.getTotalRows() - 1)
        Self.SECOND_FROM_BOTTOM_LEFT = cellPositionFactory_l.getInstanceColRow(0, touchButtonLocationHelper_l.getTotalRows() - 2)
        Self.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT = cellPositionFactory_l.getInstanceColRow(1, touchButtonLocationHelper_l.getTotalRows() - 2)
        If touchButtonLocationHelper_l.getTotalRows() > 2 Then
            Self.SECOND_FROM_TOP_LEFT = cellPositionFactory_l.getInstanceColRow(0, 1)
            Self.SECOND_FROM_TOP_RIGHT = cellPositionFactory_l.getInstanceColRow(touchButtonLocationHelper_l.getTotalColumns() - 1, 1)
        Else
            Self.SECOND_FROM_TOP_LEFT = cellPositionFactory_l.NONE
            Self.SECOND_FROM_TOP_RIGHT = cellPositionFactory_l.NONE
        End If
        If touchButtonLocationHelper_l.getTotalRows() >= 4 Then
            Local jhaN69804:Int = touchButtonLocationHelper_l.getTotalColumns() - 1; Self.THIRD_FROM_BOTTOM_RIGHT = cellPositionFactory_l.getInstanceColRow(jhaN69804, touchButtonLocationHelper_l.getTotalRows() - 3)
            Local jhaN69893:Int = touchButtonLocationHelper_l.getTotalColumns() - 1; Self.FOURTH_FROM_BOTTOM_RIGHT = cellPositionFactory_l.getInstanceColRow(jhaN69893, touchButtonLocationHelper_l.getTotalRows() - 4)
            Self.THIRD_FROM_BOTTOM_LEFT = cellPositionFactory_l.getInstanceColRow(0, touchButtonLocationHelper_l.getTotalRows() - 3)
        Else
            Self.THIRD_FROM_BOTTOM_RIGHT = cellPositionFactory_l.NONE
            Self.FOURTH_FROM_BOTTOM_RIGHT = cellPositionFactory_l.NONE
            Self.THIRD_FROM_BOTTOM_LEFT = cellPositionFactory_l.NONE
        End If
        If touchButtonLocationHelper_l.getTotalColumns() >= 4 Then
            Local jhaN70309:Int = touchButtonLocationHelper_l.getTotalColumns() - 3; Self.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory_l.getInstanceColRow(jhaN70309, touchButtonLocationHelper_l.getTotalRows() - 2)
            Local jhaN70398:Int = touchButtonLocationHelper_l.getTotalColumns() - 4; Self.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory_l.getInstanceColRow(jhaN70398, touchButtonLocationHelper_l.getTotalRows() - 2)
            Local jhaN70487:Int = touchButtonLocationHelper_l.getTotalColumns() - 3; Self.BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory_l.getInstanceColRow(jhaN70487, touchButtonLocationHelper_l.getTotalRows() - 1)
            Local jhaN70576:Int = touchButtonLocationHelper_l.getTotalColumns() - 4; Self.BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory_l.getInstanceColRow(jhaN70576, touchButtonLocationHelper_l.getTotalRows() - 1)
            Self.TOP_SECOND_FROM_LEFT = cellPositionFactory_l.getInstanceColRow(1, 0)
            Self.TOP_SECOND_FROM_RIGHT = cellPositionFactory_l.getInstanceColRow(touchButtonLocationHelper_l.getTotalColumns() - 2, 0)
        Else
            Self.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory_l.NONE
            Self.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory_l.NONE
            Self.BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory_l.NONE
            Self.BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory_l.NONE
            Self.TOP_SECOND_FROM_LEFT = cellPositionFactory_l.NONE
            Self.TOP_SECOND_FROM_RIGHT = cellPositionFactory_l.NONE
        End If
        Return Self
    End Method
End Type

Type BasicTouchButtonCellPositionFactory_S
    Global jinst:BasicTouchButtonCellPositionFactory_S

    Function jc:BasicTouchButtonCellPositionFactory_S()
        If jinst = Null Then
            jinst = New BasicTouchButtonCellPositionFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

