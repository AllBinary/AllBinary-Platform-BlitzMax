' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses DirectionFactory Exception Direction GeographicMapCellPosition StringMaker CellPosition

Type GeographicMapDirectionUtil Extends JObject
    Field MESSAGE_GeographicMapDirectionUtil:String
    Field ERROR_GeographicMapDirectionUtil_t:String
    Field EQUAL_GeographicMapDirectionUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GeographicMapDirectionUtil()
        Self.MESSAGE_GeographicMapDirectionUtil = "Cell Position should have been cached!!!"
        Self.ERROR_GeographicMapDirectionUtil_t = "Error: "
        Self.EQUAL_GeographicMapDirectionUtil = " == "
    End Method
    

    Method jinit_GeographicMapDirectionUtil:GeographicMapDirectionUtil()
        Self.jfields_GeographicMapDirectionUtil()
        Return Self
    End Method
    

    Method getDirectionFromCellPositionToAdjacentCellPosition:Direction(fromGeographicMapCellPosition:GeographicMapCellPosition, toGeographicMapCellPosition:GeographicMapCellPosition)
        Local fromColumn:Int = fromGeographicMapCellPosition.getColumn()
        Local fromRow:Int = fromGeographicMapCellPosition.getRow()
        Local goColumn:Int = toGeographicMapCellPosition.getColumn()
        Local goRow:Int = toGeographicMapCellPosition.getRow()
        Local directionFactory_l:DirectionFactory = DirectionFactory(DirectionFactory_S.getInstance())
        If (fromColumn - 1) = goColumn Then
            Return directionFactory_l.LEFT
        ElseIf (fromColumn + 1) = goColumn Then
            Return directionFactory_l.RIGHT
        ElseIf (fromRow - 1) = goRow Then
            Return directionFactory_l.UP
        ElseIf (fromRow + 1) = goRow Then
            Return directionFactory_l.DOWN
        ElseIf fromGeographicMapCellPosition = toGeographicMapCellPosition Then
            Return directionFactory_l.NO_DIRECTION
        ElseIf (fromRow = goRow) And (fromColumn = goColumn) Then
            Throw New Exception.jinit_Exception(Self.MESSAGE_GeographicMapDirectionUtil)
        End If
        Return directionFactory_l.NOT_BORDERED_WITH
    End Method
    

    Method getEightDirectionFromCellPositionToAdjacentCellPosition:Direction(fromGeographicMapCellPosition:GeographicMapCellPosition, toGeographicMapCellPosition:GeographicMapCellPosition)
        Local fromColumn:Int = fromGeographicMapCellPosition.getColumn()
        Local fromRow:Int = fromGeographicMapCellPosition.getRow()
        Local goColumn:Int = toGeographicMapCellPosition.getColumn()
        Local goRow:Int = toGeographicMapCellPosition.getRow()
        Local directionFactory_l:DirectionFactory = DirectionFactory(DirectionFactory_S.getInstance())
        If fromRow = goRow Then
            If (fromColumn - 1) = goColumn Then
                Return directionFactory_l.LEFT
            ElseIf (fromColumn + 1) = goColumn Then
                Return directionFactory_l.RIGHT
            End If
        ElseIf (fromRow - 1) = goRow Then
            If fromColumn = goColumn Then
                Return directionFactory_l.UP
            End If
            If (fromColumn - 1) = goColumn Then
                Return directionFactory_l.UP_LEFT
            ElseIf (fromColumn + 1) = goColumn Then
                Return directionFactory_l.UP_RIGHT
            End If
        ElseIf (fromRow + 1) = goRow Then
            If fromColumn = goColumn Then
                Return directionFactory_l.DOWN
            End If
            If (fromColumn - 1) = goColumn Then
                Return directionFactory_l.DOWN_LEFT
            ElseIf (fromColumn + 1) = goColumn Then
                Return directionFactory_l.DOWN_RIGHT
            End If
        ElseIf fromGeographicMapCellPosition = toGeographicMapCellPosition Then
            Return directionFactory_l.NO_DIRECTION
        ElseIf (fromRow = goRow) And (fromColumn = goColumn) Then
            Throw New Exception.jinit_Exception(Self.MESSAGE_GeographicMapDirectionUtil)
        End If
        Return directionFactory_l.NOT_BORDERED_WITH
    End Method
    

    Method getDirectionFromCellPositionToCellPosition:Direction(fromGeographicMapCellPosition:GeographicMapCellPosition, toGeographicMapCellPosition:GeographicMapCellPosition)
        Local fromColumn:Int = fromGeographicMapCellPosition.getColumn()
        Local fromRow:Int = fromGeographicMapCellPosition.getRow()
        Local goColumn:Int = toGeographicMapCellPosition.getColumn()
        Local goRow:Int = toGeographicMapCellPosition.getRow()
        Local directionFactory_l:DirectionFactory = DirectionFactory(DirectionFactory_S.getInstance())
        If fromColumn > goColumn Then
            Return directionFactory_l.LEFT
        ElseIf fromColumn < goColumn Then
            Return directionFactory_l.RIGHT
        ElseIf fromRow > goRow Then
            Return directionFactory_l.UP
        ElseIf fromRow < goRow Then
            Return directionFactory_l.DOWN
        End If
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        Local string__l:String = stringMaker_l.append(CellPosition_S.toStringCellPosition(fromGeographicMapCellPosition)).append(" == ").append(CellPosition_S.toStringCellPosition(toGeographicMapCellPosition)).toString()
        stringMaker_l.delete_(0, stringMaker_l.length())
        Throw New Exception.jinit_Exception(stringMaker_l.append("Error: ").append(string__l).toString())
    End Method
    

    Method getEightDirectionFromCellPositionToCellPosition:Direction(fromGeographicMapCellPosition:GeographicMapCellPosition, toGeographicMapCellPosition:GeographicMapCellPosition)
        Local fromColumn:Int = fromGeographicMapCellPosition.getColumn()
        Local fromRow:Int = fromGeographicMapCellPosition.getRow()
        Local goColumn:Int = toGeographicMapCellPosition.getColumn()
        Local goRow:Int = toGeographicMapCellPosition.getRow()
        Local directionFactory_l:DirectionFactory = DirectionFactory(DirectionFactory_S.getInstance())
        If fromGeographicMapCellPosition = toGeographicMapCellPosition Then
            Return directionFactory_l.NO_DIRECTION
        ElseIf fromRow = goRow Then
            If fromColumn > goColumn Then
                Return directionFactory_l.LEFT
            ElseIf fromColumn < goColumn Then
                Return directionFactory_l.RIGHT
            End If
        ElseIf fromRow > goRow Then
            If fromColumn > goColumn Then
                Return directionFactory_l.UP_LEFT
            ElseIf fromColumn < goColumn Then
                Return directionFactory_l.UP_RIGHT
            ElseIf fromColumn = goColumn Then
                Return directionFactory_l.UP
            End If
        ElseIf fromRow < goRow Then
            If fromColumn > goColumn Then
                Return directionFactory_l.DOWN_LEFT
            ElseIf fromColumn < goColumn Then
                Return directionFactory_l.DOWN_RIGHT
            ElseIf fromColumn = goColumn Then
                Return directionFactory_l.DOWN
            End If
        End If
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.ERROR_GeographicMapDirectionUtil_t)
        stringBuffer.append(CellPosition_S.toStringCellPosition(fromGeographicMapCellPosition))
        stringBuffer.append(Self.EQUAL_GeographicMapDirectionUtil)
        stringBuffer.append(CellPosition_S.toStringCellPosition(toGeographicMapCellPosition))
        Throw New Exception.jinit_Exception(stringBuffer.toString())
    End Method
End Type

Type GeographicMapDirectionUtil_S
    Global jinst:GeographicMapDirectionUtil_S
    Field instance:GeographicMapDirectionUtil

    Function jc:GeographicMapDirectionUtil_S()
        If jinst = Null Then
            jinst = New GeographicMapDirectionUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GeographicMapDirectionUtil.jinit_GeographicMapDirectionUtil()
    End Method
    

    Function getInstance:GeographicMapDirectionUtil()
        Return GeographicMapDirectionUtil_S.jc().instance
    End Function
End Type

