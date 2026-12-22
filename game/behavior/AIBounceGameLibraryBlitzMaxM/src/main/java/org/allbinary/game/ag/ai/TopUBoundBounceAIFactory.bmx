' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses ArtificialIntelligenceInterfaceFactoryInterface VelocityInterfaceCompositeInterface VelocityInterface PointFactory GPoint DisplayInfoSingleton Rectangle BoundBounceAI TopULayerBounds ReverseVelocityBoundsVisitor ArtificialIntelligenceInterface ABHashtable AllBinaryLayer GameInput Exception

Type TopUBoundBounceAIFactory Extends JObject Implements ArtificialIntelligenceInterfaceFactoryInterface

    Method jinit_TopUBoundBounceAIFactory:TopUBoundBounceAIFactory()
        Return Self
    End Method
    

    Method getInstance:ArtificialIntelligenceInterface(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Local velocityInterfaceCompositeInterface_l:VelocityInterfaceCompositeInterface = VelocityInterfaceCompositeInterface(ownerLayerInterface)
        Local velocityInterface_l:VelocityInterface = jcast_TopUBoundBounceAIFactory_velocityinterface(velocityInterfaceCompositeInterface_l.getVelocityProperties())
        Local maxDistancePerTick:Int = (velocityInterface_l.getMaxForwardVelocity() Sar velocityInterface_l.getVelocityXBasicDecimalP().getScaledFactor())
        Local halfWidth:Int = ((ownerLayerInterface.getWidth() * 2) + maxDistancePerTick) + 1
        Local halfHeight:Int = ((ownerLayerInterface.getHeight() * 2) + maxDistancePerTick) + 1
        Local point:GPoint = PointFactory_S.getInstance().createXY(halfWidth, halfHeight + 60)
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        Local jhaN72239:Int = ((displayInfo.getLastWidth() - halfWidth) - point.getX()); Local rectangle_l:Rectangle = New Rectangle.jinit_Rectangle(point, jhaN72239, ((displayInfo.getLastHeight() - halfHeight) - point.getY()))
        Local jhaN72397:TopULayerBounds = New TopULayerBounds.jinit_TopULayerBounds(rectangle_l); Return New BoundBounceAI.jinit_BoundBounceAI(ownerLayerInterface, gameInput_l, jhaN72397, New ReverseVelocityBoundsVisitor.jinit_ReverseVelocityBoundsVisitor(ownerLayerInterface))
    End Method
End Type

Type TopUBoundBounceAIFactory_S
    Global jinst:TopUBoundBounceAIFactory_S

    Function jc:TopUBoundBounceAIFactory_S()
        If jinst = Null Then
            jinst = New TopUBoundBounceAIFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_TopUBoundBounceAIFactory_velocityinterface:VelocityInterface(o:Object)
    Return VelocityInterface(o)
End Function

