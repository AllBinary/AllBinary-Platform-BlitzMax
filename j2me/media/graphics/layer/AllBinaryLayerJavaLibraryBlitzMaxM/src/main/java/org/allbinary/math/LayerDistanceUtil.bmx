' Generated Code Do Not Modify
' package org.allbinary.math
' juses MathUtil AllBinaryLayer GPoint

Type LayerDistanceUtil Extends JObject
    Field mathUtil_LayerDistanceUtil_t:MathUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LayerDistanceUtil()
        Self.mathUtil_LayerDistanceUtil_t = MathUtil_S.getInstance()
    End Method

    Method jinit_LayerDistanceUtil:LayerDistanceUtil()
        Self.jfields_LayerDistanceUtil()
        Return Self
    End Method
    

    Method getDistance:Int(layerInterface:AllBinaryLayer, layerInterface2:AllBinaryLayer)
        Local dx:Int = (layerInterface.getXP() + layerInterface.getHalfWidth()) - (layerInterface2.getXP() + layerInterface2.getHalfWidth())
        Local dy:Int = (layerInterface.getYP() + layerInterface.getHalfHeight()) - (layerInterface2.getYP() + layerInterface2.getHalfHeight())
        Return Self.mathUtil_LayerDistanceUtil_t.sqrt((dx * dx) + (dy * dy))
    End Method
    

    Method getDistance3D:Int(layerInterface:AllBinaryLayer, layerInterface2:AllBinaryLayer)
        Local dx:Int = (layerInterface.getXP() + layerInterface.getHalfWidth()) - (layerInterface2.getXP() + layerInterface2.getHalfWidth())
        Local dy:Int = (layerInterface.getYP() + layerInterface.getHalfHeight()) - (layerInterface2.getYP() + layerInterface2.getHalfHeight())
        Local dz:Int = (layerInterface.getZP() + layerInterface.getHalfDepth()) - (layerInterface2.getZP() + layerInterface2.getHalfDepth())
        Return Self.mathUtil_LayerDistanceUtil_t.sqrt(((dx * dx) + (dy * dy)) + (dz * dz))
    End Method
    

    Method getDistanceAt:Int(layerInterface:AllBinaryLayer, point:GPoint)
        Local dx:Int = layerInterface.getXP() - point.getX()
        Local dy:Int = layerInterface.getYP() - point.getY()
        Return Self.mathUtil_LayerDistanceUtil_t.sqrt((dx * dx) + (dy * dy))
    End Method
End Type

Type LayerDistanceUtil_S
    Global jinst:LayerDistanceUtil_S
    Field instance:LayerDistanceUtil

    Function jc:LayerDistanceUtil_S()
        If jinst = Null Then
            jinst = New LayerDistanceUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LayerDistanceUtil.jinit_LayerDistanceUtil()
    End Method
    

    Function getInstance:LayerDistanceUtil()
        Return LayerDistanceUtil_S.jc().instance
    End Function
End Type

