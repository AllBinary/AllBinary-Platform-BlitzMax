' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.drop
' juses DropCellPositionGeneratorInterface AllBinaryGameLayerManager BasicGeographicMap Exception GeographicMapCellPosition AllBinaryLayerManager

Type BaseDropCellPositionGenerator Extends JObject Implements DropCellPositionGeneratorInterface

    Method jinit_BaseDropCellPositionGenerator:BaseDropCellPositionGenerator()
        Return Self
    End Method
    

    Method getName:String()
        Return JR.className(Self)
    End Method
    

    Method update(allBinaryGameLayerManager_l:AllBinaryGameLayerManager, geographicMapInterface:BasicGeographicMap)
    End Method
    

    Method isDropAllowedAt:Int(geographicMapCellPosition_l:GeographicMapCellPosition)
        Return True
    End Method
    

    Method processTick(allBinaryLayerManager_l:AllBinaryLayerManager)
    End Method
End Type

Type BaseDropCellPositionGenerator_S
    Global jinst:BaseDropCellPositionGenerator_S

    Function jc:BaseDropCellPositionGenerator_S()
        If jinst = Null Then
            jinst = New BaseDropCellPositionGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

