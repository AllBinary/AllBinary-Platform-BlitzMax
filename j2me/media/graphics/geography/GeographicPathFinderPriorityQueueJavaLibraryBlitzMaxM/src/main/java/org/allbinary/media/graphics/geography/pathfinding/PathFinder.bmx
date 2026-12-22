' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses GeographicPathFinderBase LogUtil BasicArrayListUtil MathUtil ABPriorityQueue PathFindingNodeCost ABHashSet NullUtil AllBinaryTiledLayer BasicGeographicMapCellPositionFactory GeographicMapCellType RaceTrackGeographicMapCellType PathFindingNodeCostInfo BasicGeographicMap Exception PathFindingNode CommonStrings BasicArrayList MultipassState BasicArrayListD RuntimeException GeographicMapCellPosition

Type PathFinder Extends GeographicPathFinderBase
    Field logUtil_t:LogUtil
    Field basicArrayListUtil_PathFinder_t:BasicArrayListUtil
    Field mathUtil_PathFinder_t:MathUtil
    Field openPriorityQueue_PathFinder:ABPriorityQueue
    Field closedSet_PathFinder:ABHashSet
    Field geographicMapInterface_PathFinder:Object
    Field costArray_PathFinder:PathFindingNodeCost[][]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PathFinder()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicArrayListUtil_PathFinder_t = BasicArrayListUtil_S.getInstance()
        Self.mathUtil_PathFinder_t = MathUtil_S.getInstance()
        Self.openPriorityQueue_PathFinder = New ABPriorityQueue.jinit_ABPriorityQueue()
        Self.closedSet_PathFinder = New ABHashSet.jinit_ABHashSet()
        Self.geographicMapInterface_PathFinder = NullUtil_S.getInstance().NULL_OBJECT
        Self.costArray_PathFinder = PathFindingNodeCost_S.jc().NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY
    End Method

    Method jinit_PathFinder:PathFinder()
        Self.jinit_GeographicPathFinderBase()
        Self.jfields_PathFinder()
        Return Self
    End Method
    

    Method init(geographicMapInterface:BasicGeographicMap)
        Self.geographicMapInterface_PathFinder = geographicMapInterface
        Local tiledLayer:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        Self.costArray_PathFinder = PathFinder_S.jnewArray2_PathFindingNodeCost(tiledLayer.getColumns(), tiledLayer.getRows())
        Local basicGeographicMapCellPositionFactory_l:BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        Local node:PathFindingNodeCost
        Local sizeX:Int = Self.costArray_PathFinder.Length
        Local sizeY:Int = Self.costArray_PathFinder[0].Length
        If 1 Then
            Local column:Int = 0
            #jl1
            While column < sizeX
            If 1 Then
                Local row:Int = 0
                #jl2
                While row < sizeY
                Local geographicMapCellType_l:GeographicMapCellType = geographicMapInterface.getCellTypeAt(basicGeographicMapCellPositionFactory_l.getAt(column, row))
                Local raceTrackGeographicMapCellType_l:RaceTrackGeographicMapCellType = RaceTrackGeographicMapCellType(geographicMapCellType_l)
                Local jhaN72017:Object = NullUtil_S.getInstance().NULL_OBJECT; Local jhaN72041:GeographicMapCellPosition = basicGeographicMapCellPositionFactory_l.getAt(column, row); node = New PathFindingNodeCost.jinit_PathFindingNodeCost(jhaN72017, jhaN72041, New PathFindingNodeCostInfo.jinit_PathFindingNodeCostInfo(Long(raceTrackGeographicMapCellType_l.getTravelCost()), Long(-1)))
                Self.costArray_PathFinder[column][row] = node
                    row :+ 1
                Wend
            End If
                column :+ 1
            Wend
        End If
    End Method
    

    Method searchTotalPath:BasicArrayList(startPathFindingNodeList:BasicArrayList, endPathFindingNodeList:BasicArrayList, totalPaths:Int)
        Try
            Local jhaN72406:PathFindingNode = PathFindingNode(startPathFindingNodeList.get(0)); Return Self.search(jhaN72406, PathFindingNode(endPathFindingNodeList.get(0)))
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, "search", e)
            Return Self.basicArrayListUtil_PathFinder_t.getImmutableInstance()
        End Try
        Return Null
    End Method
    

    Method searchTotalPathN:BasicArrayList(startPathFindingNodeList:BasicArrayList, endPathFindingNodeList:BasicArrayList, totalPaths:Int, multipassState_l:MultipassState)
        If multipassState_l.step_ = 0 Then
            multipassState_l.step_ :+ 1
        ElseIf multipassState_l.step_ = 1 Then
            Local jhaN72967:PathFindingNode = PathFindingNode(startPathFindingNodeList.get(0)); Self.searchStart(jhaN72967, PathFindingNode(endPathFindingNodeList.get(0)), multipassState_l)
        ElseIf multipassState_l.step_ = 2 Then
            Local jhaN72859:PathFindingNode = PathFindingNode(startPathFindingNodeList.get(0)); Return Self.searchN(jhaN72859, PathFindingNode(endPathFindingNodeList.get(0)), multipassState_l)
        End If
        Return Self.basicArrayListUtil_PathFinder_t.getImmutableInstance()
    End Method
    

    Method search:BasicArrayList(startPathFindingNode:PathFindingNode, endPathFindingNode:PathFindingNode)
        Local list:BasicArrayList = Self.findPath(startPathFindingNode.geographicMapCellPosition_t, endPathFindingNode.geographicMapCellPosition_t)
        Local pathList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        pathList.add(list)
        Return pathList
    End Method
    

    Method searchStart(startPathFindingNode:PathFindingNode, endPathFindingNode:PathFindingNode, multipassState_l:MultipassState)
        Self.findPathStart(startPathFindingNode.geographicMapCellPosition_t, endPathFindingNode.geographicMapCellPosition_t, multipassState_l)
    End Method
    

    Method searchN:BasicArrayList(startPathFindingNode:PathFindingNode, endPathFindingNode:PathFindingNode, multipassState_l:MultipassState)
        Local list:BasicArrayList = Self.findPathEnd(startPathFindingNode.geographicMapCellPosition_t, endPathFindingNode.geographicMapCellPosition_t, multipassState_l)
        If list = Null Then
            Return Self.basicArrayListUtil_PathFinder_t.getImmutableInstance()
        End If
        Local pathList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        pathList.add(list)
        multipassState_l.iteration = 0
        multipassState_l.step_ = 0
        Return pathList
    End Method
    

    Method findPath:BasicArrayList(start:GeographicMapCellPosition, target:GeographicMapCellPosition)
        Self.openPriorityQueue_PathFinder.clear()
        Self.closedSet_PathFinder.clear()
        Local discoveryCalculation:Long = 0:Long
        Local node:PathFindingNodeCost
        Local targetColumn:Int = target.getColumn()
        Local targetRow:Int = target.getRow()
        Local sizeX:Int = Self.costArray_PathFinder.Length
        Local sizeY:Int = Self.costArray_PathFinder[0].Length
        If 1 Then
            Local column:Int = 0
            #jl3
            While column < sizeX
            If 1 Then
                Local row:Int = 0
                #jl4
                While row < sizeY
                discoveryCalculation = Long(Self.mathUtil_PathFinder_t.abs(column - targetColumn)) + Long(Self.mathUtil_PathFinder_t.abs(row - targetRow))
                node = Self.costArray_PathFinder[column][row]
                node.pathFindingNodeCostInfoP.totalCostP = 0:Long
                node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation
                    row :+ 1
                Wend
            End If
                column :+ 1
            Wend
        End If
        Local startNode:PathFindingNodeCost = PathFindingNodeCost(JR.agetO(PathFindingNodeCost[](JR.agetO(Self.costArray_PathFinder, start.getColumn())), start.getRow()))
        Self.openPriorityQueue_PathFinder.add(startNode)
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(Self.geographicMapInterface_PathFinder)
        Local basicGeographicMapCellPositionFactory_l:BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        Local allBinaryTiledLayer_l:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        Local targetNode:PathFindingNodeCost = PathFindingNodeCost(JR.agetO(PathFindingNodeCost[](JR.agetO(Self.costArray_PathFinder, target.getColumn())), target.getRow()))
        Local current:PathFindingNodeCost
        #jl5
        Repeat
            current = PathFindingNodeCost(Self.openPriorityQueue_PathFinder.poll())
            Self.closedSet_PathFinder.add(current)
            If current.equals(targetNode) Then
                Return Self.extractPath(start, current)
            End If
            Local neighbor:PathFindingNodeCost
            Local neighborInfo:PathFindingNodeCostInfo
            Local calculatedCost:Long = 0:Long
            If 1 Then
                Local column:Int = current.geographicMapCellPosition_t.getColumn() - 1
                #jl6
                While column < (current.geographicMapCellPosition_t.getColumn() + 2)
                If 1 Then
                    Local row:Int = current.geographicMapCellPosition_t.getRow() - 1
                    Local jfirst_jl7:Int = 1
                    #jl7
                    While jr_true
                        If jfirst_jl7 Then
                            jfirst_jl7 = 0
                        Else
                            row :+ 1
                        End If
                        If Not (row < (current.geographicMapCellPosition_t.getRow() + 2)) Then Exit jl7
                    If ((((column > 0) And (row > 0)) And (column < allBinaryTiledLayer_l.getColumns())) And (row < allBinaryTiledLayer_l.getRows())) And geographicMapInterface.isOnMap(basicGeographicMapCellPositionFactory_l.getAt(column, row)) Then
                        neighbor = Self.costArray_PathFinder[column][row]
                        If Self.closedSet_PathFinder.contains(neighbor) Then
                            Continue jl7
                        End If
                        neighborInfo = neighbor.pathFindingNodeCostInfoP
                        calculatedCost = (neighborInfo.costToEndP + neighborInfo.costFromStartP) + current.pathFindingNodeCostInfoP.totalCostP
                        If (calculatedCost < neighborInfo.totalCostP) Or (Not Self.openPriorityQueue_PathFinder.contains(neighbor)) Then
                            neighborInfo.totalCostP = calculatedCost
                            neighbor.parent = current
                            If (Not Self.openPriorityQueue_PathFinder.contains(neighbor)) Then
                                If geographicMapInterface.isOfFourDirections(current.geographicMapCellPosition_t, neighbor.geographicMapCellPosition_t) Then
                                    Self.openPriorityQueue_PathFinder.add(neighbor)
                                End If
                            End If
                        End If
                    End If
                    Wend
                End If
                    column :+ 1
                Wend
            End If
        Until Not ((Not Self.openPriorityQueue_PathFinder.isEmpty()))
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method findPathStart(start:GeographicMapCellPosition, target:GeographicMapCellPosition, multipassState_l:MultipassState)
        Self.openPriorityQueue_PathFinder.clear()
        Self.closedSet_PathFinder.clear()
        Local discoveryCalculation:Long = 0:Long
        Local node:PathFindingNodeCost
        Local targetColumn:Int = target.getColumn()
        Local targetRow:Int = target.getRow()
        Local sizeX:Int = Self.costArray_PathFinder.Length
        Local sizeY:Int = Self.costArray_PathFinder[0].Length
        If 1 Then
            Local column:Int = 0
            #jl8
            While column < sizeX
            If 1 Then
                Local row:Int = 0
                #jl9
                While row < sizeY
                discoveryCalculation = Long(Self.mathUtil_PathFinder_t.abs(column - targetColumn)) + Long(Self.mathUtil_PathFinder_t.abs(row - targetRow))
                node = Self.costArray_PathFinder[column][row]
                node.pathFindingNodeCostInfoP.totalCostP = 0:Long
                node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation
                    row :+ 1
                Wend
            End If
                column :+ 1
            Wend
        End If
        Local startNode:PathFindingNodeCost = PathFindingNodeCost(JR.agetO(PathFindingNodeCost[](JR.agetO(Self.costArray_PathFinder, start.getColumn())), start.getRow()))
        Self.openPriorityQueue_PathFinder.add(startNode)
        multipassState_l.step_ :+ 1
    End Method
    

    Method findPathEnd:BasicArrayList(start:GeographicMapCellPosition, target:GeographicMapCellPosition, multipassState_l:MultipassState)
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(Self.geographicMapInterface_PathFinder)
        Local basicGeographicMapCellPositionFactory_l:BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        Local allBinaryTiledLayer_l:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        Local targetNode:PathFindingNodeCost = PathFindingNodeCost(JR.agetO(PathFindingNodeCost[](JR.agetO(Self.costArray_PathFinder, target.getColumn())), target.getRow()))
        Local current:PathFindingNodeCost
        Local total:Int = 0
        #jl10
        Repeat
            current = PathFindingNodeCost(Self.openPriorityQueue_PathFinder.poll())
            Self.closedSet_PathFinder.add(current)
            If current.equals(targetNode) Then
                Return Self.extractPath(start, current)
            End If
            Local neighbor:PathFindingNodeCost
            Local neighborInfo:PathFindingNodeCostInfo
            Local calculatedCost:Long = 0:Long
            If 1 Then
                Local column:Int = current.geographicMapCellPosition_t.getColumn() - 1
                #jl11
                While column < (current.geographicMapCellPosition_t.getColumn() + 2)
                If 1 Then
                    Local row:Int = current.geographicMapCellPosition_t.getRow() - 1
                    Local jfirst_jl12:Int = 1
                    #jl12
                    While jr_true
                        If jfirst_jl12 Then
                            jfirst_jl12 = 0
                        Else
                            row :+ 1
                        End If
                        If Not (row < (current.geographicMapCellPosition_t.getRow() + 2)) Then Exit jl12
                    If ((((column > 0) And (row > 0)) And (column < allBinaryTiledLayer_l.getColumns())) And (row < allBinaryTiledLayer_l.getRows())) And geographicMapInterface.isOnMap(basicGeographicMapCellPositionFactory_l.getAt(column, row)) Then
                        neighbor = Self.costArray_PathFinder[column][row]
                        If Self.closedSet_PathFinder.contains(neighbor) Then
                            Continue jl12
                        End If
                        neighborInfo = neighbor.pathFindingNodeCostInfoP
                        calculatedCost = (neighborInfo.costToEndP + neighborInfo.costFromStartP) + current.pathFindingNodeCostInfoP.totalCostP
                        If (calculatedCost < neighborInfo.totalCostP) Or (Not Self.openPriorityQueue_PathFinder.contains(neighbor)) Then
                            neighborInfo.totalCostP = calculatedCost
                            neighbor.parent = current
                            If (Not Self.openPriorityQueue_PathFinder.contains(neighbor)) Then
                                If geographicMapInterface.isOfFourDirections(current.geographicMapCellPosition_t, neighbor.geographicMapCellPosition_t) Then
                                    Self.openPriorityQueue_PathFinder.add(neighbor)
                                End If
                            End If
                        End If
                    End If
                    Wend
                End If
                    column :+ 1
                Wend
            End If
            total :+ 1
            If total > 10 Then
                Return Self.basicArrayListUtil_PathFinder_t.getImmutableInstance()
            End If
        Until Not ((Not Self.openPriorityQueue_PathFinder.isEmpty()))
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method extractPath:BasicArrayList(start:GeographicMapCellPosition, current:PathFindingNodeCost)
        Local path:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        #jl13
        While current.parent <> NullUtil_S.getInstance().NULL_OBJECT
            path.add(current.geographicMapCellPosition_t)
            current = PathFindingNodeCost(current.parent)
        Wend
        path.add(start)
        Self.basicArrayListUtil_PathFinder_t.reverse(path)
        Return path
    End Method
End Type

Type PathFinder_S
    Global jinst:PathFinder_S

    Function jc:PathFinder_S()
        If jinst = Null Then
            jinst = New PathFinder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method

    Function jnewArray2_PathFindingNodeCost:PathFindingNodeCost[][](a:Int, b:Int)
        Local result:PathFindingNodeCost[][] = New PathFindingNodeCost[][a]
        For Local i:Int = 0 Until a
            result[i] = New PathFindingNodeCost[b]
        Next
        Return result
    End Function
End Type

