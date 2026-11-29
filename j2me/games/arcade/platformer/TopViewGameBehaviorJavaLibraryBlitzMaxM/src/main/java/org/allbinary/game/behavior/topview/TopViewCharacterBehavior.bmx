' Generated Code Do Not Modify
' package org.allbinary.game.behavior.topview
' juses AllBinaryLayer Direction BasicGeographicMap GeographicMapCellPosition Exception BasicTopViewGeographicMapCellTypeFactory GeographicMapCellType

Type TopViewCharacterBehavior Extends JObject

    Method jinit_TopViewCharacterBehavior:TopViewCharacterBehavior()
        Return Self
    End Method
    

    Method terrainEvent(layer:AllBinaryLayer, direction_l:Direction, x:Int, y:Int, geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellPosition_l:GeographicMapCellPosition)
    End Method
    

    Method terrainMove(layer:AllBinaryLayer, geographicMapInterfaceArray:BasicGeographicMap[], x:Int, y:Int)
    End Method
    

    Method hasSolidBlock:Int(geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[])
        Local size:Int = geographicMapInterfaceArray.Length
        Local basicTopViewGeographicMapCellTypeFactory_l:BasicTopViewGeographicMapCellTypeFactory
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            basicTopViewGeographicMapCellTypeFactory_l = BasicTopViewGeographicMapCellTypeFactory(geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory())
            If basicTopViewGeographicMapCellTypeFactory_l.BLOCK_CELL_TYPE.isType(geographicMapCellTypeArray[index]) Then
                Return True
            End If
                index :+ 1
            Wend
        End If
        Return False
    End Method
End Type

Type TopViewCharacterBehavior_S
    Global jinst:TopViewCharacterBehavior_S

    Function jc:TopViewCharacterBehavior_S()
        If jinst = Null Then
            jinst = New TopViewCharacterBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

