' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses BasicAI LayerBounds BoundsVisitorInterface AllBinaryLayer GameInput Exception Rectangle Graphics AllBinaryLayerManager

Type BoundBounceAI Extends BasicAI
    Field currentRelativeAngle:Int
    Field layerBounds_BoundBounceAI_t:LayerBounds
    Field boundsVisitorInterface_BoundBounceAI_t:BoundsVisitorInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BoundBounceAI()
        Self.currentRelativeAngle = 0
    End Method
    

    Method jinit_BoundBounceAI:BoundBounceAI(ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput, layerBounds_l:LayerBounds, boundsVisitorInterface_l:BoundsVisitorInterface)
        Self.jinit_BasicAI(ownerLayerInterface, gameInput_l)
        Self.jfields_BoundBounceAI()
        Self.layerBounds_BoundBounceAI_t = layerBounds_l
        Self.boundsVisitorInterface_BoundBounceAI_t = boundsVisitorInterface_l
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        Local rectange:Rectangle = Self.layerBounds_BoundBounceAI_t.getRectangleP()
        Local jhaN71403:Int = rectange.getPoint().getX(); Local jhaN71427:Int = rectange.getPoint().getY(); Local jhaN71451:Int = rectange.getWidth(); graphics_l.drawRect(jhaN71403, jhaN71427, jhaN71451, rectange.getHeight())
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        Self.layerBounds_BoundBounceAI_t.visit(Self.boundsVisitorInterface_BoundBounceAI_t)
    End Method
End Type

Type BoundBounceAI_S
    Global jinst:BoundBounceAI_S

    Function jc:BoundBounceAI_S()
        If jinst = Null Then
            jinst = New BoundBounceAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

