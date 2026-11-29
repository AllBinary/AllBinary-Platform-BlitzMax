' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.drop
' juses AllBinaryGameLayerManager BasicGeographicMap Exception AllBinaryLayerManager GeographicMapCellPosition

Interface DropCellPositionGeneratorInterface
    Method getName:String()
    Method update(allBinaryGameLayerManager_l:AllBinaryGameLayerManager, geographicMapInterface:BasicGeographicMap)
    Method processTick(allBinaryLayerManager_l:AllBinaryLayerManager)
    Method isDropAllowedAt:Int(geographicMapCellPosition_l:GeographicMapCellPosition)
End Interface

Type DropCellPositionGeneratorInterface_S
    Global jinst:DropCellPositionGeneratorInterface_S

    Function jc:DropCellPositionGeneratorInterface_S()
        If jinst = Null Then
            jinst = New DropCellPositionGeneratorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

