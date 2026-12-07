' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses BoundsVisitorInterface LogUtil VelocityInterface LayerInterface VelocityInterfaceCompositeInterface

Type ReverseVelocityBoundsVisitor Extends JObject Implements BoundsVisitorInterface
    Field logUtil_t:LogUtil
    Field velocityInterface_t:VelocityInterface
    Field layerInterface_ReverseVelocityBoundsVisitor_t:LayerInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ReverseVelocityBoundsVisitor()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ReverseVelocityBoundsVisitor:ReverseVelocityBoundsVisitor(layerInterface_l:LayerInterface)
        Self.jfields_ReverseVelocityBoundsVisitor()
        Self.layerInterface_ReverseVelocityBoundsVisitor_t = layerInterface_l
        Local velocityInterfaceCompositeInterface_l:VelocityInterfaceCompositeInterface = VelocityInterfaceCompositeInterface(layerInterface_l)
        Self.velocityInterface_t = jcast_ReverseVelocityBoundsVisitor_velocityinterface(velocityInterfaceCompositeInterface_l.getVelocityProperties())
        Return Self
    End Method
    

    Method getX:Int()
        Return Self.layerInterface_ReverseVelocityBoundsVisitor_t.getXP()
    End Method
    

    Method getY:Int()
        Return Self.layerInterface_ReverseVelocityBoundsVisitor_t.getYP()
    End Method
    

    Method minX()
        If Self.velocityInterface_t.getVelocityXBasicDecimalP().getUnscaled() < 0:Long Then
            Self.velocityInterface_t.getVelocityXBasicDecimalP().multiplyint(-1)
        End If
    End Method
    

    Method maxX()
        If Self.velocityInterface_t.getVelocityXBasicDecimalP().getUnscaled() > 0:Long Then
            Self.velocityInterface_t.getVelocityXBasicDecimalP().multiplyint(-1)
        End If
    End Method
    

    Method minY()
        If Self.velocityInterface_t.getVelocityYBasicDecimalP().getUnscaled() < 0:Long Then
            Self.velocityInterface_t.getVelocityYBasicDecimalP().multiplyint(-1)
        End If
    End Method
    

    Method maxY()
        If Self.velocityInterface_t.getVelocityYBasicDecimalP().getUnscaled() > 0:Long Then
            Self.velocityInterface_t.getVelocityYBasicDecimalP().multiplyint(-1)
        End If
    End Method
End Type

Type ReverseVelocityBoundsVisitor_S
    Global jinst:ReverseVelocityBoundsVisitor_S

    Function jc:ReverseVelocityBoundsVisitor_S()
        If jinst = Null Then
            jinst = New ReverseVelocityBoundsVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_ReverseVelocityBoundsVisitor_velocityinterface:VelocityInterface(o:Object)
    Return VelocityInterface(o)
End Function

