' Generated Code Do Not Modify
' package org.allbinary.game.behavior.topview.placement
' juses TiledMap

Type TileMapPlacementVisitor Extends JObject

    Method jinit_TileMapPlacementVisitor:TileMapPlacementVisitor()
        Return Self
    End Method
    

    Method visit(lastMap:TiledMap, mapData:Int[][])
    End Method
End Type

Type TileMapPlacementVisitor_S
    Global jinst:TileMapPlacementVisitor_S

    Function jc:TileMapPlacementVisitor_S()
        If jinst = Null Then
            jinst = New TileMapPlacementVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

