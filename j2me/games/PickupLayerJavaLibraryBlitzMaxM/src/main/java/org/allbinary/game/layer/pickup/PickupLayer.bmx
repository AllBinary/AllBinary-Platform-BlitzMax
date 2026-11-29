' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses MultiPlayerGameLayer PickedUpLayerInterface PickupableInterface CountedPickedUpLayerInterfaceFactory PickedUpLayerInterfaceFactoryInterface NullAnimationFactory Animation BasicGroupFactory CollidableAlwaysPickupNeverCollideBehaviorFactory RemoteInfo Rectangle ViewPositionBase Exception Graphics DestroyedLayerProcessor OpenGLSurfaceChangedInterface GL

Type PickupLayer Extends MultiPlayerGameLayer Implements PickedUpLayerInterface, PickupableInterface
    Field pickedUpLayerInterfaceFactoryInterface_PickupLayer_t:PickedUpLayerInterfaceFactoryInterface
    Field destroyed_PickupLayer:Int
    Field animationInterface_PickupLayer:Animation

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PickupLayer()
        Self.pickedUpLayerInterfaceFactoryInterface_PickupLayer_t = CountedPickedUpLayerInterfaceFactory_S.jc().NULL_COUNTED_PICKUP_LAYER_FACTORY
        Self.animationInterface_PickupLayer = NullAnimationFactory_S.getFactoryInstance().getInstance(0)
    End Method
    

    Method jinit_PickupLayer:PickupLayer(name:String, remoteInfo_l:RemoteInfo, total:Int, pickedUpLayerInterfaceFactoryInterface_l:PickedUpLayerInterfaceFactoryInterface, animationInterface:Animation, rectangle_l:Rectangle, viewPosition:ViewPositionBase)
        Self.jinit_MultiPlayerGameLayer(remoteInfo_l, BasicGroupFactory_S.getInstance().NONE_ARRAY, name, rectangle_l, viewPosition)
        Self.jfields_PickupLayer()
        Self.setCollidableInferface(CollidableAlwaysPickupNeverCollideBehaviorFactory_S.getInstance().createBehavior())
        Self.setLayerWidth(10)
        Self.setLayerHeight(10)
        Self.init(pickedUpLayerInterfaceFactoryInterface_l, animationInterface)
        Return Self
    End Method
    

    Method init(pickedUpLayerInterfaceFactoryInterface_l:PickedUpLayerInterfaceFactoryInterface, animationInterface:Animation)
        Self.pickedUpLayerInterfaceFactoryInterface_PickupLayer_t = pickedUpLayerInterfaceFactoryInterface_l
        Self.animationInterface_PickupLayer = animationInterface
        Self.setDestroyed(False)
    End Method
    

    Method initXYZ(x:Int, y:Int, z:Int)
        Self.setPosition(x, y, z)
    End Method
    

    Method paint(graphics_l:Graphics)
        Local viewPosition:ViewPositionBase = Self.getViewPosition()
        Local viewX:Int = viewPosition.getX()
        Local viewY:Int = viewPosition.getY()
        Self.animationInterface_PickupLayer.paintXY(graphics_l, viewX, viewY)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
        Local viewPosition:ViewPositionBase = Self.getViewPosition()
        Local viewX:Int = viewPosition.getX()
        Local viewY:Int = viewPosition.getY()
        Self.animationInterface_PickupLayer.paintThreedXYZ(graphics_l, viewX, viewY, 3)
    End Method
    

    Method getPickedUpLayerInterfaceFactoryInterface:PickedUpLayerInterfaceFactoryInterface()
        Return Self.pickedUpLayerInterfaceFactoryInterface_PickupLayer_t
    End Method
    

    Method setPickedUp()
        Self.setDestroyed(True)
    End Method
    

    Method isDestroyed:Int()
        Return Self.destroyed_PickupLayer
    End Method
    

    Method setDestroyed(destroyed:Int)
        Self.destroyed_PickupLayer = destroyed
        If Self.isDestroyed() Then
            DestroyedLayerProcessor_S.getInstance().add(Self)
        End If
    End Method
    

    Method damage(damage:Int, damageType:Int)
    End Method
    

    Method getDamage:Int(damageType:Int)
        Return 0
    End Method
    

    Method set(gl_l:GL)
        Local openGLSurfaceChangedInterface_l:OpenGLSurfaceChangedInterface = OpenGLSurfaceChangedInterface(Self.animationInterface_PickupLayer)
        openGLSurfaceChangedInterface_l.set(gl_l)
    End Method
End Type

Type PickupLayer_S
    Global jinst:PickupLayer_S

    Function jc:PickupLayer_S()
        If jinst = Null Then
            jinst = New PickupLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

