' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses CollidableDestroyableDamageableBehavior CollisionTypeFactory CollisionType VehiclePropertiesCompositeInterface CollidableDestroyableDamageableLayer PickedUpLayerInterface CollidableCompositeLayer Exception ForcedLogUtil CollidableInterfaceCompositeInterface VehicleProperties VehicleFrictionProperties

Type CollidableVehicleBehavior Extends CollidableDestroyableDamageableBehavior
    Field totalImpactVelocity:Long
    Field halfImpactVelocityX_CollidableVehicleBehavior:Long
    Field halfImpactVelocityY_CollidableVehicleBehavior:Long

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CollidableVehicleBehavior()
        Self.totalImpactVelocity = 0:Long
    End Method
    

    Method jinit_CollidableVehicleBehavior:CollidableVehicleBehavior(collidable:Int)
        Self.jinit_CollidableDestroyableDamageableBehavior(collidable)
        Self.jfields_CollidableVehicleBehavior()
        Return Self
    End Method
    

    Method collide(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface_l:CollidableCompositeLayer)
        Local collisionTypeFactory_l:CollisionTypeFactory = CollisionTypeFactory(CollisionTypeFactory_S.getInstance())
        Local collisionType_l:CollisionType = CollisionType(collidableInterfaceCompositeInterface_l.getCollidableInferface().getCollisionTypeWith(ownerLayer))
        If collisionType_l = collisionTypeFactory_l.PICKUP Then
            Local collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer = (CollidableDestroyableDamageableLayer(ownerLayer))
            collidableDestroyableDamageableLayer_l.getPickupBehavior().doPickupLayer(PickedUpLayerInterface(collidableInterfaceCompositeInterface_l))
        ElseIf collisionType_l = collisionTypeFactory_l.COLLISION Then
            Super.collide(ownerLayer, collidableInterfaceCompositeInterface_l)
        Else
            Self.collideVehicle(ownerLayer, VehiclePropertiesCompositeInterface(collidableInterfaceCompositeInterface_l))
        End If
    End Method
    

    Method collideInterface(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface_l:CollidableInterfaceCompositeInterface)
        ForcedLogUtil_S.log("Don't Use Interface Version It Is Slower", Self)
    End Method
    

    Method collideVehicle(ownerLayer:CollidableCompositeLayer, vehiclePropertiesCompositeInterface_l:VehiclePropertiesCompositeInterface)
        Local ownerVehicleLayerInterface:VehiclePropertiesCompositeInterface = (VehiclePropertiesCompositeInterface(ownerLayer))
        Local ownerVehicleProperties:VehicleProperties = ownerVehicleLayerInterface.getVehicleProperties()
        Local vehicleProperties_l:VehicleProperties = vehiclePropertiesCompositeInterface_l.getVehicleProperties()
        Local impactVelocityX:Long = ownerVehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() - vehicleProperties_l.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
        Local impactVelocityY:Long = ownerVehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() - vehicleProperties_l.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
        If impactVelocityX <> 0:Long Then
            Self.halfImpactVelocityX_CollidableVehicleBehavior = (impactVelocityX Sar 1)
            ownerVehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(Self.halfImpactVelocityX_CollidableVehicleBehavior)
            vehicleProperties_l.getVelocityProperties().getVelocityXBasicDecimalP().addlong(Self.halfImpactVelocityX_CollidableVehicleBehavior)
        Else
        End If
        If impactVelocityY <> 0:Long Then
            Self.halfImpactVelocityY_CollidableVehicleBehavior = (impactVelocityY Sar 1)
            ownerVehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().addlong(Self.halfImpactVelocityY_CollidableVehicleBehavior)
            vehicleProperties_l.getVelocityProperties().getVelocityXBasicDecimalP().addlong(Self.halfImpactVelocityY_CollidableVehicleBehavior)
        Else
        End If
        Self.collideFriction(ownerVehicleLayerInterface)
        Self.collideFriction(vehiclePropertiesCompositeInterface_l)
        Self.totalImpactVelocity = impactVelocityX + impactVelocityY
    End Method
    

    Method collideFriction(vehiclePropertiesCompositeInterface_l:VehiclePropertiesCompositeInterface)
        Local vehicleFrictionProperties_l:VehicleFrictionProperties = VehicleFrictionProperties(vehiclePropertiesCompositeInterface_l.getVehicleProperties().getVehicleFrictionProperties())
        vehiclePropertiesCompositeInterface_l.getVehicleProperties().getVehicleFrictionProperties().friction(vehiclePropertiesCompositeInterface_l.getVehicleProperties().getVelocityProperties(), vehicleFrictionProperties_l.getCrashFrictionNominator())
    End Method
End Type

Type CollidableVehicleBehavior_S
    Global jinst:CollidableVehicleBehavior_S

    Function jc:CollidableVehicleBehavior_S()
        If jinst = Null Then
            jinst = New CollidableVehicleBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

