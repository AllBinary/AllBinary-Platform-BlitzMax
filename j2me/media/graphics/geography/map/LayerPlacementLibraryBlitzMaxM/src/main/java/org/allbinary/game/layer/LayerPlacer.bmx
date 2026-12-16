' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses EnumerationUtil LayerInterfaceVisitor GPoint LayerPlacementInterface BasicArrayList Exception LayerInterfaceFactory ABHashtable Enumeration AllBinaryLayer PointFactory LayerPlacementType LayerPlacementTypeFactory

Type LayerPlacer Extends JObject
    Field enumerationUtil_LayerPlacer_t:EnumerationUtil
    Field layerInterfaceVisitor_t:LayerInterfaceVisitor
    Field dimension_LayerPlacer:GPoint

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LayerPlacer()
        Self.enumerationUtil_LayerPlacer_t = EnumerationUtil_S.getInstance()
    End Method
    

    Method jinit_LayerPlacer:LayerPlacer(layerInterfaceVisitor_l:LayerInterfaceVisitor, dimension:GPoint)
        Self.jfields_LayerPlacer()
        Self.layerInterfaceVisitor_t = layerInterfaceVisitor_l
        Self.dimension_LayerPlacer = dimension
        Return Self
    End Method
    

    Method processList(list:BasicArrayList)
        Local size:Int = list.size()
        Local layerPlacementInterface_l:LayerPlacementInterface
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            layerPlacementInterface_l = LayerPlacementInterface(list.objectArray[index])
            Self.process(layerPlacementInterface_l)
                index :+ 1
            Wend
        End If
    End Method
    

    Method process(layerPlacementInterface_l:LayerPlacementInterface)
        Local relativePoint:GPoint = Self.getPoint(layerPlacementInterface_l)
        Local layerInterfaceFactory_l:LayerInterfaceFactory = LayerInterfaceFactory_S.getInstance()
        Local hashtable:ABHashtable = layerPlacementInterface_l.getInstance()
        Local enumeration_l:Enumeration = hashtable.keys()
        Local point:GPoint
        Local layerHashtable:ABHashtable
        Local x:Int = 0
        Local y:Int = 0
        Local z:Int = 0
        Local layerInterface:AllBinaryLayer
        #jl2
        While Self.enumerationUtil_LayerPlacer_t.hasMoreElements(enumeration_l)
            point = GPoint(Self.enumerationUtil_LayerPlacer_t.nextElement(enumeration_l))
            layerHashtable = ABHashtable(hashtable.get(point))
            x = point.getX() + relativePoint.getX()
            y = point.getY() + relativePoint.getY()
            z = point.getZ() + relativePoint.getZ()
            layerInterface = layerInterfaceFactory_l.getNexInstance(layerHashtable, x, y, z)
            Self.layerInterfaceVisitor_t.visit(layerInterface)
        Wend
    End Method
    

    Method getPoint:GPoint(layerPlacementInterface_l:LayerPlacementInterface)
        Local pointFactory_l:PointFactory = PointFactory_S.getInstance()
        Local layerPlacementType_l:LayerPlacementType = layerPlacementInterface_l.getLayerType()
        If layerPlacementType_l = LayerPlacementTypeFactory_S.getInstance().MAP_t Then
            Local width:Int = layerPlacementInterface_l.getWidth()
            Local height:Int = layerPlacementInterface_l.getHeight()
            Local x:Int = ((Self.dimension_LayerPlacer.getX() - width) / 2)
            Local y:Int = ((Self.dimension_LayerPlacer.getY() - height) / 2)
            Return pointFactory_l.createXY(x, y)
        ElseIf layerPlacementType_l = LayerPlacementTypeFactory_S.getInstance().UP Then
            Local width:Int = layerPlacementInterface_l.getWidth()
            Local height:Int = layerPlacementInterface_l.getHeight()
            Local x:Int = ((Self.dimension_LayerPlacer.getX() - width) / 2)
            Local y:Int = -height
            Return pointFactory_l.createXY(x, y)
        Else
            Throw New Exception.jinit_Exception("PlacementType Not Recognized")
        End If
        Return Null
    End Method
End Type

Type LayerPlacer_S
    Global jinst:LayerPlacer_S

    Function jc:LayerPlacer_S()
        If jinst = Null Then
            jinst = New LayerPlacer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

