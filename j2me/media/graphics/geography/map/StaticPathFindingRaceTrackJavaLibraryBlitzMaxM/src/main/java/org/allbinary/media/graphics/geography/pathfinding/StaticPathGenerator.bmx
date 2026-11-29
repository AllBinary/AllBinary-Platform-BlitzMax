' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses PathGeneratorInterface LogUtil BasicArrayListUtil PreLogUtil CommonStrings Exception BasicArrayListD BasicArrayList CellPosition GeographicMapCellPosition BasicGeographicMapCellPositionFactory PathCacheFactory JInteger SmallIntegerSingletonFactory PathData StringMaker StringUtil BasicGeographicMap GeographicMapCellHistory PathFindingInfo

Type StaticPathGenerator Extends JObject Implements PathGeneratorInterface
    Field logUtil_t:LogUtil
    Field basicArrayListUtil_StaticPathGenerator_t:BasicArrayListUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StaticPathGenerator()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicArrayListUtil_StaticPathGenerator_t = BasicArrayListUtil_S.getInstance()
    End Method
    

    Method jinit_StaticPathGenerator:StaticPathGenerator()
        Self.jfields_StaticPathGenerator()
        PreLogUtil_S.put("Using Static Path Finding", Self, CommonStrings_S.getInstance().CONSTRUCTOR)
        Return Self
    End Method
    

    Method init(geographicMapInterface:Object, totalPaths:Int)
    End Method
    

    Method getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList:BasicArrayList(geographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory, pathList:BasicArrayList)
        Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local size:Int = pathList.size()
        Local basicGeographicMapCellPosition:CellPosition
        Local geographicMapCellPosition_l:GeographicMapCellPosition
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            basicGeographicMapCellPosition = CellPosition(pathList.get(index))
            geographicMapCellPosition_l = geographicMapCellPositionFactory.getAt(basicGeographicMapCellPosition.getColumn(), basicGeographicMapCellPosition.getRow())
            list.add(geographicMapCellPosition_l)
                index :+ 1
            Wend
        End If
        Return list
    End Method
    

    Method createList:BasicArrayList(geographicMapInterface:BasicGeographicMap, geographicMapCellHistory_l:GeographicMapCellHistory, pathFindingInfo_l:PathFindingInfo, totalPaths:Int)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Try
            Local pathCacheFactory_l:PathCacheFactory = PathCacheFactory_S.getInstance()
            Local mapIdInteger:JInteger = geographicMapInterface.getAllBinaryTiledLayer().getDataId()
            Local list:BasicArrayList = pathCacheFactory_l.getOrCreate(mapIdInteger)
            If list = Self.basicArrayListUtil_StaticPathGenerator_t.getImmutableInstance() Then
                list = New BasicArrayListD.jinit_BasicArrayListD()
                Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
                Local geographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
                Local id:Int = PathData_S.getInstance().OFFSET + mapIdInteger.intValue()
                Local basicList:BasicArrayList = pathCacheFactory_l.getOrCreate(smallIntegerSingletonFactory_l.getAt(id))
                Local size:Int = basicList.size()
                Local pathList:BasicArrayList
                If 1 Then
                    Local index:Int = 0
                    #jl2
                    While index < size
                    pathList = Self.getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(geographicMapCellPositionFactory, BasicArrayList(basicList.get(index)))
                    list.add(pathList)
                        index :+ 1
                    Wend
                End If
                pathCacheFactory_l.add(mapIdInteger, list)
                pathCacheFactory_l.remove(smallIntegerSingletonFactory_l.getAt(id))
            End If
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Using Cached Path(s): ").append(StringUtil_S.getInstance().toString(list)).toString(), Self, commonStrings_l.GET_INSTANCE)
            Return list
        Catch e:Exception
            Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.GET_INSTANCE, e)
            Return New BasicArrayListD.jinit_BasicArrayListD()
        End Try
        Return Null
    End Method
End Type

Type StaticPathGenerator_S
    Global jinst:StaticPathGenerator_S

    Function jc:StaticPathGenerator_S()
        If jinst = Null Then
            jinst = New StaticPathGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

