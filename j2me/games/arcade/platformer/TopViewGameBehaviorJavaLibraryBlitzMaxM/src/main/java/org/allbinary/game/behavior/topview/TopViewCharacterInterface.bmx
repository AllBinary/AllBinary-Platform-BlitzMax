' Generated Code Do Not Modify
' package org.allbinary.game.behavior.topview
' juses BasicGeographicMap GeographicMapCellType GeographicMapCellPosition Exception

Interface TopViewCharacterInterface
    Method terrainMove(geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], x:Int, y:Int)
    Method terrainEvent(x:Int, y:Int, geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], geographicMapCellPosition_l:GeographicMapCellPosition)
    Method move()
    Method upp()
    Method leftp()
    Method rightp()
    Method reset()
End Interface

Type TopViewCharacterInterface_S
    Global jinst:TopViewCharacterInterface_S

    Function jc:TopViewCharacterInterface_S()
        If jinst = Null Then
            jinst = New TopViewCharacterInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

