' Generated Code Do Not Modify
' package org.allbinary.game.behavior.topview.placement
' juses TileMapPlacementVisitor LogUtil MyRandomFactory TileLayer TiledMap CommonStrings

Type PropsTileMapPlacementVisitor Extends TileMapPlacementVisitor
    Field logUtil_t:LogUtil
    Field randomFactory_PropsTileMapPlacementVisitor:MyRandomFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PropsTileMapPlacementVisitor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.randomFactory_PropsTileMapPlacementVisitor = MyRandomFactory_S.getInstance()
    End Method

    Method jinit_PropsTileMapPlacementVisitor:PropsTileMapPlacementVisitor()
        Self.jinit_TileMapPlacementVisitor()
        Self.jfields_PropsTileMapPlacementVisitor()
        Return Self
    End Method
    

    Method visit(lastMap:TiledMap, mapData:Int[][])
        Local layerIndex:Int = 0
        Local tileLayer_l:TileLayer = (TileLayer(lastMap.getLayer(layerIndex)))
        Local mapArray:Int[][] = tileLayer_l.getMapArray()
        Local size:Int = mapData.Length
        Local size2:Int = mapData[0].Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            If 1 Then
                Local index2:Int = 0
                #jl2
                While index2 < size2
                If mapArray[index][index2] = 14 Then
                Else
                    Self.visit2(mapArray, mapData, index, index2)
                End If
                If (index Mod 7) = 0 Then
                    If mapArray[index][index2] = 19 Then
                        Local randomInt:Int = Self.randomFactory_PropsTileMapPlacementVisitor.getAbsoluteNextIntAllowZero(3)
                        If randomInt = 0 Then
                            mapData[index][index2] = 1
                        ElseIf randomInt = 1 Then
                            mapData[index][index2] = 81
                        ElseIf randomInt = 2 Then
                            mapData[index][index2] = 97
                        End If
                    ElseIf mapArray[index][index2] = 17 Then
                        Local randomInt:Int = Self.randomFactory_PropsTileMapPlacementVisitor.getAbsoluteNextIntAllowZero(3)
                        If randomInt = 0 Then
                            mapData[index][index2] = 17
                        ElseIf randomInt = 1 Then
                            mapData[index][index2] = 81
                        ElseIf randomInt = 2 Then
                            mapData[index][index2] = 97
                        End If
                    End If
                End If
                If (index2 Mod 7) = 0 Then
                    If mapArray[index][index2] = 34 Then
                        Local randomInt:Int = Self.randomFactory_PropsTileMapPlacementVisitor.getAbsoluteNextIntAllowZero(4)
                        If randomInt = 0 Then
                            mapData[index][index2] = 33
                        ElseIf randomInt = 1 Then
                            mapData[index][index2] = 65
                        ElseIf randomInt = 2 Then
                            mapData[index][index2] = 81
                        ElseIf randomInt = 3 Then
                            mapData[index][index2] = 97
                        End If
                    End If
                End If
                    index2 :+ 1
                Wend
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method visit2(mapArray:Int[][], mapData:Int[][], index:Int, index2:Int)
        Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
        Local countX:Int = 0
        Local countY:Int = 0
        Local index3:Int = index - 1
        If 1 Then
            Local index4:Int = index2 - 1
            #jl3
            While index4 > 0
            index3 :- 1
            If (index3 < 0) Or (index4 < 0) Then
                Return
            End If
            If (mapArray[index3][index4] <> 14) Or (mapData[index3][index4] <> 0) Then
                If (countX > 10) And (countY > 10) Then
                    If 1 Then
                        Local index5:Int = index3 + 1
                        #jl4
                        While index5 < (index - 1)
                        If 1 Then
                            Local index6:Int = index4 + 1
                            #jl5
                            While index6 < (index2 - 1)
                            If (mapArray[index5][index6] <> 14) Or (mapData[index5][index6] <> 0) Then
                                Return
                            End If
                                index6 :+ 1
                            Wend
                        End If
                            index5 :+ 1
                        Wend
                    End If
                    Local x:Int = index - (countX / 2)
                    Local y:Int = index2 - (countY / 2)
                    If (((x >= 0) And (y >= 0)) And (x < mapData.Length)) And (y < mapData[0].Length) Then
                    End If
                End If
                Return
            End If
            countY :+ 1
            countX :+ 1
                index4 :- 1
            Wend
        End If
    End Method
End Type

Type PropsTileMapPlacementVisitor_S
    Global jinst:PropsTileMapPlacementVisitor_S

    Function jc:PropsTileMapPlacementVisitor_S()
        If jinst = Null Then
            jinst = New PropsTileMapPlacementVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

