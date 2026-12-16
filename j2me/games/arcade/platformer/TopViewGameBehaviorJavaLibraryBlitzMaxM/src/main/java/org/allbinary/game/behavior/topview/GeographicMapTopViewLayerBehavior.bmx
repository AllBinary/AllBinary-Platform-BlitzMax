' Generated Code Do Not Modify
' package org.allbinary.game.behavior.topview
' juses TopViewGameLayerBehavior SimpleGeographicMapCellPositionFactory GeographicMapCellPosition BasicGeographicMap GeographicMapCellType VelocityProperties AllBinaryLayer Exception BasicArrayList BasicTopViewGeographicMapCellTypeFactory

Type GeographicMapTopViewLayerBehavior Extends TopViewGameLayerBehavior
    

    Method jinit_GeographicMapTopViewLayerBehavior:GeographicMapTopViewLayerBehavior(maxGravityActionIndex:Int)
        Self.jinit_TopViewGameLayerBehavior(maxGravityActionIndex)
        Return Self
    End Method
    

    Method getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation:GeographicMapCellPosition(geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], velocityProperties_l:VelocityProperties, layer:AllBinaryLayer, x:Int, y:Int)
        Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
    End Method
    

    Method getGeographicMapCellPositionIfNotSolidBlockOrOffMap:GeographicMapCellPosition(geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], geographicMapCellPosition_l:GeographicMapCellPosition, velocityProperties_l:VelocityProperties, layer:AllBinaryLayer)
        Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
    End Method
    

    Method getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap:GeographicMapCellPosition(geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], geographicMapCellPositionList:BasicArrayList, velocityProperties_l:VelocityProperties, layer:AllBinaryLayer)
        Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
    End Method
    

    Method gravity_a4(velocityProperties_l:VelocityProperties, geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], geographicMapCellPosition_l:GeographicMapCellPosition)
    End Method
    

    Method left(geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], velocityProperties_l:VelocityProperties, layer:AllBinaryLayer)
    End Method
    

    Method move:Int(geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], velocityProperties_l:VelocityProperties, layer:AllBinaryLayer, x:Int, y:Int)
        Return False
    End Method
    

    Method moveAndLand(geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], geographicMapCellPosition_l:GeographicMapCellPosition, velocityProperties_l:VelocityProperties, layer:AllBinaryLayer, x:Int, y:Int)
    End Method
    

    Method right(geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], velocityProperties_l:VelocityProperties, layer:AllBinaryLayer)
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
    

    Method isOffMap:Int(geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[])
        Local size:Int = geographicMapInterfaceArray.Length
        Local basicTopViewGeographicMapCellTypeFactory_l:BasicTopViewGeographicMapCellTypeFactory
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            basicTopViewGeographicMapCellTypeFactory_l = BasicTopViewGeographicMapCellTypeFactory(geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory())
            If basicTopViewGeographicMapCellTypeFactory_l.OFF_MAP_CELL_TYPE.isType(geographicMapCellTypeArray[index]) Then
                Return True
            End If
                index :+ 1
            Wend
        End If
        Return False
    End Method
End Type

Type GeographicMapTopViewLayerBehavior_S
    Global jinst:GeographicMapTopViewLayerBehavior_S

    Function jc:GeographicMapTopViewLayerBehavior_S()
        If jinst = Null Then
            jinst = New GeographicMapTopViewLayerBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

