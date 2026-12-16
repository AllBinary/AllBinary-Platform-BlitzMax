' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses LogUtil GeographicMapCellPositionFactoryInitVisitorInterface BasicGeographicMap PathFindingInfo GeographicMapCellTypeFactory RaceTrackRoadsGeographicMapCellHistoryFactory CommonSeps StringMaker Exception AllBinaryTiledLayer GeographicMapCellPosition PathFindingNode NullUtil RuntimeException

Type BasePathFindingInfoFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasePathFindingInfoFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_BasePathFindingInfoFactory:BasePathFindingInfoFactory()
        Self.jfields_BasePathFindingInfoFactory()
        Return Self
    End Method
    

    Method init(geographicMapInterface:BasicGeographicMap, pathFindingInfo_l:PathFindingInfo, mapArray:Int[][])
        ' Java local class RaceTrackGeographicMapCellPositionFactoryInitVisitor is not converted
        geographicMapInterface.getGeographicMapCellPositionFactory().visit(New BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jinit_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor(Self, Self, geographicMapInterface, pathFindingInfo_l, mapArray))
    End Method
    

    Method addStartPathFindingNode(pathFindingInfo_l:PathFindingInfo, startGeographicMapCellPosition:GeographicMapCellPosition)
        pathFindingInfo_l.addStartPathFindingNode(New PathFindingNode.jinit_PathFindingNode(NullUtil_S.getInstance().NULL_OBJECT, startGeographicMapCellPosition))
    End Method
    

    Method addEndPathFindingNode(pathFindingInfo_l:PathFindingInfo, endGeographicMapCellPosition:GeographicMapCellPosition)
        pathFindingInfo_l.addEndPathFindingNode(New PathFindingNode.jinit_PathFindingNode(NullUtil_S.getInstance().NULL_OBJECT, endGeographicMapCellPosition))
    End Method
    

    Method getInstancePathFindingInfo:PathFindingInfo(geographicMapInterface:BasicGeographicMap, graphArray:Int[][])
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type BasePathFindingInfoFactory_S
    Global jinst:BasePathFindingInfoFactory_S

    Function jc:BasePathFindingInfoFactory_S()
        If jinst = Null Then
            jinst = New BasePathFindingInfoFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor Extends JObject Implements GeographicMapCellPositionFactoryInitVisitorInterface
    Field jouter_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor:BasePathFindingInfoFactory
    Field startLineId_RaceTrackGeographicMapCellPositionFactoryInitVisitor:Int
    Field finishLineId_RaceTrackGeographicMapCellPositionFactoryInitVisitor:Int
    Field pathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor:BasePathFindingInfoFactory
    Field geographicMapInterface_RaceTrackGeographicMapCellPositionFactoryInitVisitor:BasicGeographicMap
    Field pathFindingInfo_RaceTrackGeographicMapCellPositionFactoryInitVisitor_t:PathFindingInfo
    Field mapArray_RaceTrackGeographicMapCellPositionFactoryInitVisitor:Int[][]
            

            Method jinit_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor:BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor(jouter:BasePathFindingInfoFactory, pathFindingInfoFactory:BasePathFindingInfoFactory, geographicMapInterface:BasicGeographicMap, pathFindingInfo_l:PathFindingInfo, mapArray:Int[][])
                Self.jouter_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor = jouter
                Self.pathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor = pathFindingInfoFactory
                Self.geographicMapInterface_RaceTrackGeographicMapCellPositionFactoryInitVisitor = geographicMapInterface
                Self.pathFindingInfo_RaceTrackGeographicMapCellPositionFactoryInitVisitor_t = pathFindingInfo_l
                Self.mapArray_RaceTrackGeographicMapCellPositionFactoryInitVisitor = mapArray
                Local raceTrackGeographicMapCellTypeFactory:GeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory()
                Self.startLineId_RaceTrackGeographicMapCellPositionFactoryInitVisitor = raceTrackGeographicMapCellTypeFactory.getStartType()
                Self.finishLineId_RaceTrackGeographicMapCellPositionFactoryInitVisitor = raceTrackGeographicMapCellTypeFactory.getEndType()
                Return Self
            End Method
            

            Method visit(tiledLayer:AllBinaryTiledLayer, cellPosition:GeographicMapCellPosition)
                Local row:Int = cellPosition.getRow()
                Local column:Int = cellPosition.getColumn()
                Try
                    Local cellTypeId:Int = Self.mapArray_RaceTrackGeographicMapCellPositionFactoryInitVisitor[row][column]
                    Local geographicCellType:Int = Self.geographicMapInterface_RaceTrackGeographicMapCellPositionFactoryInitVisitor.getCellTypeFromMapCellTypeInt(cellTypeId)
                    If geographicCellType = Self.startLineId_RaceTrackGeographicMapCellPositionFactoryInitVisitor Then
                        Self.pathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.addStartPathFindingNode(Self.pathFindingInfo_RaceTrackGeographicMapCellPositionFactoryInitVisitor_t, cellPosition)
                    End If
                    If geographicCellType = Self.finishLineId_RaceTrackGeographicMapCellPositionFactoryInitVisitor Then
                        If geographicCellType = Self.startLineId_RaceTrackGeographicMapCellPositionFactoryInitVisitor Then
                            Self.pathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.addEndPathFindingNode(Self.pathFindingInfo_RaceTrackGeographicMapCellPositionFactoryInitVisitor_t, Self.geographicMapInterface_RaceTrackGeographicMapCellPositionFactoryInitVisitor.getGeographicMapCellPositionFactoryInterface().getInstance(Self.geographicMapInterface_RaceTrackGeographicMapCellPositionFactoryInitVisitor, cellPosition.getColumn(), cellPosition.getRow(), tiledLayer.getColumns(), tiledLayer.getRows(), tiledLayer.getCellWidth(), tiledLayer.getCellHeight()))
                        Else
                            Self.pathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.addEndPathFindingNode(Self.pathFindingInfo_RaceTrackGeographicMapCellPositionFactoryInitVisitor_t, cellPosition)
                        End If
                    End If
                    Local raceTrackGeographicMapCellTypeFactory:GeographicMapCellTypeFactory = Self.geographicMapInterface_RaceTrackGeographicMapCellPositionFactoryInitVisitor.getGeographicMapCellTypeFactory()
                    Local geographicMapCellTypeFactory_l:GeographicMapCellTypeFactory = GeographicMapCellTypeFactory(GeographicMapCellTypeFactory_S.getInstance())
                    If raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellTypeFactory_l.get(geographicCellType)) Then
                        RaceTrackRoadsGeographicMapCellHistoryFactory_S.getInstance().track(cellPosition)
                    Else
                    End If
                Catch e:Exception
                    Local commonSeps_l:CommonSeps = CommonSeps(CommonSeps_S.getInstance())
                    Self.pathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.logUtil_t.put(New StringMaker.jinit_StringMaker().append(commonSeps_l.BRACKET_OPEN).appendint(row).append(commonSeps_l.BRACKET_CLOSE).append(commonSeps_l.BRACKET_OPEN).appendint(column).append("] in [").appendint(Self.mapArray_RaceTrackGeographicMapCellPositionFactoryInitVisitor.Length).append(commonSeps_l.BRACKET_CLOSE).append(commonSeps_l.BRACKET_OPEN).appendint(Self.mapArray_RaceTrackGeographicMapCellPositionFactoryInitVisitor[0].Length).append(commonSeps_l.BRACKET_CLOSE).toString(), Self, "visit", e)
                    Throw e
                End Try
            End Method
End Type

Type BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor_S
    Global jinst:BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor_S

    Function jc:BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor_S()
        If jinst = Null Then
            jinst = New BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

