' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint
' juses BasicArrayListD BasicArrayList CellPosition AllBinaryLayer

Type WaypointCellPositionHistory Extends JObject
    Field positionList_WaypointCellPositionHistory:BasicArrayList
    Field layerList_WaypointCellPositionHistory:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WaypointCellPositionHistory()
        Self.positionList_WaypointCellPositionHistory = New BasicArrayListD.jinit_BasicArrayListD()
        Self.layerList_WaypointCellPositionHistory = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_WaypointCellPositionHistory:WaypointCellPositionHistory()
        Self.jfields_WaypointCellPositionHistory()
        Return Self
    End Method
    

    Method add(cellPosition_l:CellPosition, layerInterface:AllBinaryLayer)
        Self.positionList_WaypointCellPositionHistory.add(cellPosition_l)
        Self.layerList_WaypointCellPositionHistory.add(layerInterface)
    End Method
    

    Method addList(list:BasicArrayList, layerInterface:AllBinaryLayer)
        If 1 Then
            Local index:Int = list.size() - 1
            #jl1
            While index >= 0
            Self.add(CellPosition(list.get(index)), layerInterface)
                index :- 1
            Wend
        End If
    End Method
    

    Method remove(cellPosition_l:CellPosition)
        Local index:Int = Self.positionList_WaypointCellPositionHistory.indexOf(cellPosition_l)
        If index >= 0 Then
            Self.positionList_WaypointCellPositionHistory.removeAt(index)
            Self.layerList_WaypointCellPositionHistory.removeAt(index)
        End If
    End Method
    

    Method removeLayer(layerInterface:AllBinaryLayer)
        Local index:Int = 0
        #jl2
        While index <> -1
            index = Self.layerList_WaypointCellPositionHistory.indexOf(layerInterface)
            If index >= 0 Then
                Self.positionList_WaypointCellPositionHistory.removeAt(index)
                Self.layerList_WaypointCellPositionHistory.removeAt(index)
            End If
        Wend
    End Method
    

    Method clear()
        Self.positionList_WaypointCellPositionHistory.clear()
        Self.layerList_WaypointCellPositionHistory.clear()
    End Method
    

    Method isCellPositionWithDrop:Int(cellPosition_l:CellPosition)
        Return Self.positionList_WaypointCellPositionHistory.contains(cellPosition_l)
    End Method
    

    Method anyCellPositionWithDrop:Int(list:BasicArrayList)
        If 1 Then
            Local index:Int = list.size() - 1
            #jl3
            While index >= 0
            If Self.isCellPositionWithDrop(CellPosition(list.get(index))) Then
                Return True
            End If
                index :- 1
            Wend
        End If
        Return False
    End Method
    

    Method getLayerInterface:AllBinaryLayer(cellPosition_l:CellPosition)
        Local index:Int = Self.positionList_WaypointCellPositionHistory.indexOf(cellPosition_l)
        If index >= 0 Then
            Return AllBinaryLayer(Self.layerList_WaypointCellPositionHistory.get(index))
        Else
            Return AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER
        End If
        Return Null
    End Method
End Type

Type WaypointCellPositionHistory_S
    Global jinst:WaypointCellPositionHistory_S
    Field SINGLETON:WaypointCellPositionHistory

    Function jc:WaypointCellPositionHistory_S()
        If jinst = Null Then
            jinst = New WaypointCellPositionHistory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New WaypointCellPositionHistory.jinit_WaypointCellPositionHistory()
    End Method
    

    Function getInstance:WaypointCellPositionHistory()
        Return WaypointCellPositionHistory_S.jc().SINGLETON
    End Function
End Type

