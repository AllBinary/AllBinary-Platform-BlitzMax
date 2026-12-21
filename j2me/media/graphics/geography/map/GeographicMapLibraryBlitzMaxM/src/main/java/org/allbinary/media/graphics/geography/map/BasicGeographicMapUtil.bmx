' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses LogUtil Exception GeographicMapCellPosition ABLayer BasicGeographicMap

Type BasicGeographicMapUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicGeographicMapUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_BasicGeographicMapUtil:BasicGeographicMapUtil()
        Self.jfields_BasicGeographicMapUtil()
        Return Self
    End Method
    

    Method getBorderingRow:Int(direction:Int, oldGeographicMapCellPosition:GeographicMapCellPosition)
        Local LOCATION_CHANGE:Int = 1
        Select direction
        Case 0
                Return oldGeographicMapCellPosition.getRow()
        Case 1
                Return oldGeographicMapCellPosition.getRow()
        Case 2
                Return (oldGeographicMapCellPosition.getRow() + LOCATION_CHANGE)
        Case 3
                Return (oldGeographicMapCellPosition.getRow() - LOCATION_CHANGE)
        Default
                Throw New Exception.jinit_Exception("Only Four Directions")
        End Select
        Return 0
    End Method
    

    Method getBorderingColumn:Int(direction:Int, oldGeographicMapCellPosition:GeographicMapCellPosition)
        Local LOCATION_CHANGE:Int = 1
        Select direction
        Case 0
                Return (oldGeographicMapCellPosition.getColumn() - LOCATION_CHANGE)
        Case 1
                Return (oldGeographicMapCellPosition.getColumn() + LOCATION_CHANGE)
        Case 2
                Return oldGeographicMapCellPosition.getColumn()
        Case 3
                Return oldGeographicMapCellPosition.getColumn()
        Default
                Throw New Exception.jinit_Exception("Only Four Directions")
        End Select
        Return 0
    End Method
    

    Method isSameCellPosition:Int(fromGeographicMapCellPosition:GeographicMapCellPosition, toGeographicMapCellPosition:GeographicMapCellPosition)
        Local fromColumn:Int = fromGeographicMapCellPosition.getColumn()
        Local fromRow:Int = fromGeographicMapCellPosition.getRow()
        Local goColumn:Int = toGeographicMapCellPosition.getColumn()
        Local goRow:Int = toGeographicMapCellPosition.getRow()
        If (fromColumn = goColumn) And (fromRow = goRow) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method createAllBinaryTiledLayerArray:ABLayer[](geographicMapInterfaceArray:BasicGeographicMap[])
        Local tiledLayerArray:ABLayer[] = New ABLayer[geographicMapInterfaceArray.Length]
        Return Self.getAllBinaryTiledLayerArray(geographicMapInterfaceArray, tiledLayerArray, 0)
    End Method
    

    Method getAllBinaryTiledLayerArray:ABLayer[](geographicMapInterfaceArray:BasicGeographicMap[], tiledLayerArray:ABLayer[], startIndex:Int)
        Local geographicMapInterface:BasicGeographicMap
        Local size:Int = geographicMapInterfaceArray.Length
        Local count:Int = 0
        If 1 Then
            Local index:Int = size + startIndex
            #jl1
            While JR.preAddI(index, -1) >= startIndex
            geographicMapInterface = geographicMapInterfaceArray[index]
            JR.asetO(tiledLayerArray, JR.postAddI(count, 1), geographicMapInterface.getAllBinaryTiledLayer())
            Wend
        End If
        Return tiledLayerArray
    End Method
    

    Method move(geographicMapInterfaceArray:BasicGeographicMap[], dx:Int, dy:Int)
        Local geographicMapInterface:BasicGeographicMap
        Local size:Int = geographicMapInterfaceArray.Length
        If 1 Then
            Local index:Int = size
            #jl2
            While JR.preAddI(index, -1) >= 0
            geographicMapInterface = geographicMapInterfaceArray[index]
            geographicMapInterface.getAllBinaryTiledLayer().moveDXY(dx, dy)
            Wend
        End If
    End Method
    

    Method setPosition(geographicMapInterfaceArray:BasicGeographicMap[], x:Int, y:Int)
        Local geographicMapInterface:BasicGeographicMap
        Local size:Int = geographicMapInterfaceArray.Length
        If 1 Then
            Local index:Int = size
            #jl3
            While JR.preAddI(index, -1) >= 0
            geographicMapInterface = geographicMapInterfaceArray[index]
            geographicMapInterface.getAllBinaryTiledLayer().setPosition(x, y, geographicMapInterface.getAllBinaryTiledLayer().getZP())
            Wend
        End If
    End Method
End Type

Type BasicGeographicMapUtil_S
    Global jinst:BasicGeographicMapUtil_S
    Field instance:BasicGeographicMapUtil

    Function jc:BasicGeographicMapUtil_S()
        If jinst = Null Then
            jinst = New BasicGeographicMapUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicGeographicMapUtil.jinit_BasicGeographicMapUtil()
    End Method
    

    Function getInstance:BasicGeographicMapUtil()
        Return BasicGeographicMapUtil_S.jc().instance
    End Function
End Type

