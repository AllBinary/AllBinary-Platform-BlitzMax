' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses GeographicMapCellPositionAreaBase CellPositionsUtil LayerCoveringCellPositionsUtil BasicArrayListS BasicArrayList CircularIndexUtil AllBinaryLayer BasicArrayListUtil Exception BasicGeographicMap GeographicMapCellPosition

Type GeographicMapCellPositionArea Extends GeographicMapCellPositionAreaBase
    Field cellPositionsUtil_GeographicMapCellPositionArea_t:CellPositionsUtil
    Field layerCoveringCellPositionsUtil_GeographicMapCellPositionArea_t:LayerCoveringCellPositionsUtil
    Field reusableOccupyingGeographicMapCellPositionList_GeographicMapCellPositionArea:BasicArrayList
    Field reusableSurroundingGeographicMapCellPositionList_GeographicMapCellPositionArea:BasicArrayList
    Field surroundingCircularIndexUtil_GeographicMapCellPositionArea:CircularIndexUtil
    Field layerInterface_GeographicMapCellPositionArea:AllBinaryLayer
    Field LIST_GeographicMapCellPositionArea_t:BasicArrayList
    Field occupyingGeographicMapCellPositionList_GeographicMapCellPositionArea:BasicArrayList
    Field surroundingGeographicMapCellPositionList_GeographicMapCellPositionArea:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GeographicMapCellPositionArea()
        Self.cellPositionsUtil_GeographicMapCellPositionArea_t = CellPositionsUtil_S.getInstance()
        Self.layerCoveringCellPositionsUtil_GeographicMapCellPositionArea_t = LayerCoveringCellPositionsUtil_S.getInstance()
        Self.reusableOccupyingGeographicMapCellPositionList_GeographicMapCellPositionArea = New BasicArrayListS.jinit_BasicArrayListS(4)
        Self.reusableSurroundingGeographicMapCellPositionList_GeographicMapCellPositionArea = New BasicArrayListS.jinit_BasicArrayListS(12)
        Self.surroundingCircularIndexUtil_GeographicMapCellPositionArea = CircularIndexUtil_S.createInstance(0)
        Self.LIST_GeographicMapCellPositionArea_t = BasicArrayListUtil_S.getInstance().getImmutableInstance()
        Self.occupyingGeographicMapCellPositionList_GeographicMapCellPositionArea = Self.LIST_GeographicMapCellPositionArea_t
        Self.surroundingGeographicMapCellPositionList_GeographicMapCellPositionArea = Self.LIST_GeographicMapCellPositionArea_t
    End Method
    

    Method jinit_GeographicMapCellPositionArea:GeographicMapCellPositionArea(layerInterface:AllBinaryLayer)
        Self.jinit_GeographicMapCellPositionAreaBase()
        Self.jfields_GeographicMapCellPositionArea()
        Self.layerInterface_GeographicMapCellPositionArea = layerInterface
        Return Self
    End Method
    

    Method update(geographicMapInterface:BasicGeographicMap)
        Local jhaN71141:Int = Self.layerInterface_GeographicMapCellPositionArea.getXP(); Self.occupyingGeographicMapCellPositionList_GeographicMapCellPositionArea = Self.layerCoveringCellPositionsUtil_GeographicMapCellPositionArea_t.getAllXY(geographicMapInterface, Self.layerInterface_GeographicMapCellPositionArea, jhaN71141, Self.layerInterface_GeographicMapCellPositionArea.getYP(), Self.reusableOccupyingGeographicMapCellPositionList_GeographicMapCellPositionArea)
        Self.surroundingGeographicMapCellPositionList_GeographicMapCellPositionArea = Self.cellPositionsUtil_GeographicMapCellPositionArea_t.getAllSurrounding(geographicMapInterface, Self.occupyingGeographicMapCellPositionList_GeographicMapCellPositionArea, Self.reusableSurroundingGeographicMapCellPositionList_GeographicMapCellPositionArea)
        Self.surroundingCircularIndexUtil_GeographicMapCellPositionArea.setSize(Self.surroundingGeographicMapCellPositionList_GeographicMapCellPositionArea.size())
    End Method
    

    Method getOccupyingGeographicMapCellPositionList:BasicArrayList()
        Return Self.occupyingGeographicMapCellPositionList_GeographicMapCellPositionArea
    End Method
    

    Method getSurroundingGeographicMapCellPositionList:BasicArrayList()
        Return Self.surroundingGeographicMapCellPositionList_GeographicMapCellPositionArea
    End Method
    

    Method getNextSurroundingGeographicMapCellPosition:GeographicMapCellPosition()
        Local geographicMapCellPosition_l:GeographicMapCellPosition = GeographicMapCellPosition(Self.surroundingGeographicMapCellPositionList_GeographicMapCellPositionArea.get(Self.surroundingCircularIndexUtil_GeographicMapCellPositionArea.getIndex()))
        Self.surroundingCircularIndexUtil_GeographicMapCellPositionArea.next_()
        Return geographicMapCellPosition_l
    End Method
End Type

Type GeographicMapCellPositionArea_S
    Global jinst:GeographicMapCellPositionArea_S

    Function jc:GeographicMapCellPositionArea_S()
        If jinst = Null Then
            jinst = New GeographicMapCellPositionArea_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

