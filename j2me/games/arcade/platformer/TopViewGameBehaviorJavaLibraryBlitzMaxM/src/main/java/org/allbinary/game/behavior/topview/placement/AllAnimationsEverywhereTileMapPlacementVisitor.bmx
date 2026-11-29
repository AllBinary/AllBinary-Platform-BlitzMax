' Generated Code Do Not Modify
' package org.allbinary.game.behavior.topview.placement
' juses TileMapPlacementVisitor TiledMap

Type AllAnimationsEverywhereTileMapPlacementVisitor Extends TileMapPlacementVisitor

    Method jinit_AllAnimationsEverywhereTileMapPlacementVisitor:AllAnimationsEverywhereTileMapPlacementVisitor()
        Self.jinit_TileMapPlacementVisitor()
        Return Self
    End Method
    

    Method visit(lastMap:TiledMap, mapData:Int[][])
        Local size:Int = mapData.Length
        Local size2:Int = mapData[0].Length - 7
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            If 1 Then
                Local index2:Int = 0
                #jl2
                While index2 < size2
                mapData[index][index2] = 1
                mapData[index][index2 + 1] = 17
                mapData[index][index2 + 2] = 33
                mapData[index][index2 + 3] = 49
                mapData[index][index2 + 4] = 65
                mapData[index][index2 + 5] = 81
                mapData[index][index2 + 6] = 97
                    index2 :+ 7
                Wend
            End If
                index :+ 1
            Wend
        End If
    End Method
End Type

Type AllAnimationsEverywhereTileMapPlacementVisitor_S
    Global jinst:AllAnimationsEverywhereTileMapPlacementVisitor_S

    Function jc:AllAnimationsEverywhereTileMapPlacementVisitor_S()
        If jinst = Null Then
            jinst = New AllAnimationsEverywhereTileMapPlacementVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

