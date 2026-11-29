' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.drop
' juses CellPositionFactory BasicArrayListD BasicArrayList CellPosition AllBinaryLayer

Type DropCellPositionHistory Extends JObject
    Field cellPositionFactory_DropCellPositionHistory_t:CellPositionFactory
    Field positionList_DropCellPositionHistory:BasicArrayList
    Field layerList_DropCellPositionHistory:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DropCellPositionHistory()
        Self.cellPositionFactory_DropCellPositionHistory_t = CellPositionFactory_S.getInstance()
        Self.positionList_DropCellPositionHistory = New BasicArrayListD.jinit_BasicArrayListD()
        Self.layerList_DropCellPositionHistory = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_DropCellPositionHistory:DropCellPositionHistory()
        Self.jfields_DropCellPositionHistory()
        Return Self
    End Method
    

    Method add(cellPosition_l:CellPosition, layerInterface:AllBinaryLayer)
        Self.positionList_DropCellPositionHistory.add(cellPosition_l)
        Self.layerList_DropCellPositionHistory.add(layerInterface)
    End Method
    

    Method addAll(list:BasicArrayList, layerInterface:AllBinaryLayer)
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
        Local index:Int = Self.positionList_DropCellPositionHistory.indexOf(cellPosition_l)
        If index >= 0 Then
            Self.positionList_DropCellPositionHistory.removeAt(index)
            Self.layerList_DropCellPositionHistory.removeAt(index)
        End If
    End Method
    

    Method removeAll(layerInterface:AllBinaryLayer)
        Local index:Int = 0
        #jl2
        While index <> -1
            index = Self.layerList_DropCellPositionHistory.indexOf(layerInterface)
            If index >= 0 Then
                Self.positionList_DropCellPositionHistory.removeAt(index)
                Self.layerList_DropCellPositionHistory.removeAt(index)
            End If
        Wend
    End Method
    

    Method clear()
        Self.positionList_DropCellPositionHistory.clear()
        Self.layerList_DropCellPositionHistory.clear()
    End Method
    

    Method isCellPositionWithDrop:Int(cellPosition_l:CellPosition)
        Return Self.positionList_DropCellPositionHistory.contains(cellPosition_l)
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
    

    Method getCellPositionWithDrop:CellPosition(list:BasicArrayList)
        Local cellPosition_l:CellPosition
        If 1 Then
            Local index:Int = list.size() - 1
            #jl4
            While index >= 0
            cellPosition_l = CellPosition(list.get(index))
            If Self.isCellPositionWithDrop(cellPosition_l) Then
                Return cellPosition_l
            End If
                index :- 1
            Wend
        End If
        Return Self.cellPositionFactory_DropCellPositionHistory_t.NONE
    End Method
    

    Method getLayerInterface:AllBinaryLayer(cellPosition_l:CellPosition)
        Local index:Int = Self.positionList_DropCellPositionHistory.indexOf(cellPosition_l)
        If index >= 0 Then
            Return AllBinaryLayer(Self.layerList_DropCellPositionHistory.get(index))
        Else
            Return AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER
        End If
        Return Null
    End Method
End Type

Type DropCellPositionHistory_S
    Global jinst:DropCellPositionHistory_S
    Field SINGLETON:DropCellPositionHistory

    Function jc:DropCellPositionHistory_S()
        If jinst = Null Then
            jinst = New DropCellPositionHistory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New DropCellPositionHistory.jinit_DropCellPositionHistory()
    End Method
    

    Function getInstance:DropCellPositionHistory()
        Return DropCellPositionHistory_S.jc().SINGLETON
    End Function
End Type

