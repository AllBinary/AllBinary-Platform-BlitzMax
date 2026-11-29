' Generated Code Do Not Modify
' package org.allbinary.layer
' juses LogUtil SmallIntegerSingletonFactory JInteger CommonStrings CanvasStrings Graphics IllegalArgumentException StringMaker

Type ABLayer Extends JObject
    Field logUtil_t:LogUtil
    Field x:Int
    Field y:Int
    Field z:Int
    Field width_Layer:Int
    Field height_Layer:Int
    Field visible_Layer:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ABLayer()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.z = 3
        Self.visible_Layer = True
    End Method
    

    Method jinit_ABLayer:ABLayer(width:Int, height:Int)
        Self.jfields_ABLayer()
        Self.setLayerWidth(width)
        Self.setLayerHeight(height)
        Return Self
    End Method
    

    Method setPosition(x:Int, y:Int, z:Int)
        Self.x = x
        Self.y = y
        Self.z = z
    End Method
    

    Method moveDXY(dx:Int, dy:Int)
        Self.x :+ dx
        Self.y :+ dy
    End Method
    

    Method moveDXYZ(dx:Int, dy:Int, dz:Int)
        Self.x :+ dx
        Self.y :+ dy
        Self.z :+ dz
    End Method
    

    Method getXP:Int()
        Return Self.x
    End Method
    

    Method getYP:Int()
        Return Self.y
    End Method
    

    Method getZP:Int()
        Return Self.z
    End Method
    

    Method getWidth:Int()
        Return Self.width_Layer
    End Method
    

    Method getHeight:Int()
        Return Self.height_Layer
    End Method
    

    Method getDepth:Long()
        Return 0:Long
    End Method
    

    Method setVisible(visible:Int)
        Self.visible_Layer = visible
    End Method
    

    Method isVisible:Int()
        Return Self.visible_Layer
    End Method
    

    Method paint(graphics_l:Graphics)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local canvasStrings_l:CanvasStrings = CanvasStrings_S.getInstance()
        Self.logUtil_t.putF(commonStrings_l.NOT_IMPLEMENTED, Self, canvasStrings_l.PAINT)
    End Method
    

    Method setLayerWidth(width:Int)
        If width < 0 Then
            Throw New IllegalArgumentException.jinit_IllegalArgumentException()
        End If
        Self.width_Layer = width
    End Method
    

    Method setLayerHeight(height:Int)
        If height < 0 Then
            Throw New IllegalArgumentException.jinit_IllegalArgumentException()
        End If
        Self.height_Layer = height
    End Method
    

    Method toStringAppend(stringBuffer:StringMaker)
    End Method
End Type

Type ABLayer_S
    Global jinst:ABLayer_S
    Field ID:JInteger

    Function jc:ABLayer_S()
        If jinst = Null Then
            jinst = New ABLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.ID = SmallIntegerSingletonFactory_S.getInstance().getAt(0)
    End Method
End Type

