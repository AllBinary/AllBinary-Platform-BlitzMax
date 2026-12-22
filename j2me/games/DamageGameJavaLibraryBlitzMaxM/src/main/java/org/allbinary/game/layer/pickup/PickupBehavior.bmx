' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses PickupBehaviorInterface NullUtil CollidableCompositeLayer LogUtil HealthInterfaceCompositeInterface CommonStrings Exception PickupProcessorInterface PickedUpLayerInterfaceFactoryInterface PickedUpLayerType PickedUpLayerTypeFactory CollidableDestroyableDamageableLayer CountedPickedUpLayerInterfaceFactoryInterface PreLogUtil PickedUpLayerInterface CountedLayerInterfaceFactoryPart PartInterface CountedPickedUpLayerInterfaceFactory

Type PickupBehavior Extends JObject Implements PickupBehaviorInterface
    Field logUtil_t:LogUtil
    Field countedIndex_PickupBehavior:Int
    Field ownerLayerInterface_PickupBehavior:CollidableCompositeLayer

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PickupBehavior()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PickupBehavior:PickupBehavior(ownerLayerInterface:CollidableCompositeLayer, countedIndex:Int)
        Self.jfields_PickupBehavior()
        Self.ownerLayerInterface_PickupBehavior = ownerLayerInterface
        Self.countedIndex_PickupBehavior = countedIndex
        Return Self
    End Method
    

    Method doPickup(pickupProcessorInterface_l:PickupProcessorInterface)
        Try
            Local healthInterfaceCompositeInterface_l:HealthInterfaceCompositeInterface = HealthInterfaceCompositeInterface(Self.ownerLayerInterface_PickupBehavior)
            If healthInterfaceCompositeInterface_l.getHealthInterface().isAlive() Then
                pickupProcessorInterface_l.process(Self.ownerLayerInterface_PickupBehavior)
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, "doPickup", e)
        End Try
    End Method
    

    Method doPickupLayer(pickupLayerInterface:PickedUpLayerInterface)
        Try
            Local pickedUpLayerInterfaceFactoryInterface_l:PickedUpLayerInterfaceFactoryInterface = pickupLayerInterface.getPickedUpLayerInterfaceFactoryInterface()
            Local pickedUpLayerType_l:PickedUpLayerType = pickedUpLayerInterfaceFactoryInterface_l.getPickedUpLayerType()
            Local pickedUpLayerTypeFactory_l:PickedUpLayerTypeFactory = PickedUpLayerTypeFactory_S.getInstance()
            If (((pickedUpLayerType_l = pickedUpLayerTypeFactory_l.BEAM) Or (pickedUpLayerType_l = pickedUpLayerTypeFactory_l.MINE)) Or (pickedUpLayerType_l = pickedUpLayerTypeFactory_l.PROJECTILE)) Or (pickedUpLayerType_l = pickedUpLayerTypeFactory_l.ENHANCEMENT) Then
                Self.add(CountedPickedUpLayerInterfaceFactoryInterface(pickedUpLayerInterfaceFactoryInterface_l))
            ElseIf pickedUpLayerInterfaceFactoryInterface_l.getPickedUpLayerType() = pickedUpLayerTypeFactory_l.PART Then
                Local collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer(Self.ownerLayerInterface_PickupBehavior)
                collidableDestroyableDamageableLayer_l.addPart(pickedUpLayerInterfaceFactoryInterface_l)
            ElseIf pickedUpLayerType_l = pickedUpLayerTypeFactory_l.NONE Then
            Else
                Local pickupProcessorInterface_l:PickupProcessorInterface = PickupProcessorInterface(pickedUpLayerInterfaceFactoryInterface_l)
                Self.doPickup(pickupProcessorInterface_l)
            End If
            pickupLayerInterface.setPickedUp()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            PreLogUtil_S.putOE(commonStrings_l.EXCEPTION_t, Self, "doPickup", e)
        End Try
    End Method
    

    Method add(countedPickedUpLayerInterfaceFactoryInterface_l:CountedPickedUpLayerInterfaceFactoryInterface)
        Local partIndex:Int = countedPickedUpLayerInterfaceFactoryInterface_l.getId() + Self.countedIndex_PickupBehavior
        Self.addAt(countedPickedUpLayerInterfaceFactoryInterface_l, partIndex)
    End Method
    

    Method addAt(countedPickedUpLayerInterfaceFactoryInterface_l:CountedPickedUpLayerInterfaceFactoryInterface, partIndex:Int)
        Local collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer(Self.ownerLayerInterface_PickupBehavior)
        Local countedLayerInterfaceFactory:CountedLayerInterfaceFactoryPart = CountedLayerInterfaceFactoryPart(PartInterface(JR.agetO(collidableDestroyableDamageableLayer_l.getPartInterfaceArray(), partIndex)))
        countedLayerInterfaceFactory.setTotal(countedLayerInterfaceFactory.getTotal() + countedPickedUpLayerInterfaceFactoryInterface_l.getTotal())
    End Method
    

    Method getFirstAvailableCountedLayerInterfaceFactory:CountedLayerInterfaceFactoryPart(pickedUpLayerTypeArray:PickedUpLayerType[])
        Local collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer(Self.ownerLayerInterface_PickupBehavior)
        Local partInterfaceArray:PartInterface[] = collidableDestroyableDamageableLayer_l.getPartInterfaceArray()
        Local size:Int = partInterfaceArray.Length
        Local nextCountedLayerInterfaceFactory:CountedLayerInterfaceFactoryPart
        Local countedPickedUpLayerInterfaceFactory_l:CountedPickedUpLayerInterfaceFactory
        If 1 Then
            Local index:Int = Self.countedIndex_PickupBehavior
            #jl1
            While index < size
            nextCountedLayerInterfaceFactory = CountedLayerInterfaceFactoryPart(PartInterface(JR.agetO(collidableDestroyableDamageableLayer_l.getPartInterfaceArray(), index)))
            countedPickedUpLayerInterfaceFactory_l = nextCountedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory()
            If 1 Then
                Local index2:Int = pickedUpLayerTypeArray.Length
                #jl2
                While JR.preAddI(index2, -1) >= 0
                If countedPickedUpLayerInterfaceFactory_l.getPickedUpLayerType() = pickedUpLayerTypeArray[index2] Then
                    If nextCountedLayerInterfaceFactory.getTotal() > 0 Then
                        Return nextCountedLayerInterfaceFactory
                    End If
                End If
                Wend
            End If
                index :+ 1
            Wend
        End If
        Return CountedLayerInterfaceFactoryPart_S.jc().NULL_COUNTED_LAYER_INTERFACE_FACTORY
    End Method
    

    Method getCountedLayerInterfaceFactoryForSlot:CountedLayerInterfaceFactoryPart(slotIndex:Int)
        Local currentSlot:Int = 0
        Local collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer(Self.ownerLayerInterface_PickupBehavior)
        Local partInterfaceArray:PartInterface[] = collidableDestroyableDamageableLayer_l.getPartInterfaceArray()
        Local size:Int = partInterfaceArray.Length
        Local nextCountedLayerInterfaceFactory:CountedLayerInterfaceFactoryPart
        If 1 Then
            Local index:Int = Self.countedIndex_PickupBehavior
            #jl3
            While index < size
            nextCountedLayerInterfaceFactory = CountedLayerInterfaceFactoryPart(PartInterface(JR.agetO(collidableDestroyableDamageableLayer_l.getPartInterfaceArray(), index)))
            If nextCountedLayerInterfaceFactory.getTotal() > 0 Then
                If currentSlot = slotIndex Then
                    Return nextCountedLayerInterfaceFactory
                Else
                    currentSlot :+ 1
                End If
            End If
                index :+ 1
            Wend
        End If
        Return CountedLayerInterfaceFactoryPart_S.jc().NULL_COUNTED_LAYER_INTERFACE_FACTORY
    End Method
    

    Method getCountedIndex:Int()
        Return Self.countedIndex_PickupBehavior
    End Method
End Type

Type PickupBehavior_S
    Global jinst:PickupBehavior_S
    Field NULL_PICKUP_BEHAVIOR:Object

    Function jc:PickupBehavior_S()
        If jinst = Null Then
            jinst = New PickupBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_PICKUP_BEHAVIOR = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getNullInstance:PickupBehavior()
        If PickupBehavior_S.jc().NULL_PICKUP_BEHAVIOR = NullUtil_S.getInstance().NULL_OBJECT Then
            PickupBehavior_S.jc().NULL_PICKUP_BEHAVIOR = New PickupBehavior.jinit_PickupBehavior(CollidableCompositeLayer_S.getNullInstance(), 0)
        End If
        Return jcast_PickupBehavior_pickupbehavior(PickupBehavior_S.jc().NULL_PICKUP_BEHAVIOR)
    End Function
End Type

Function jcast_PickupBehavior_pickupbehavior:PickupBehavior(o:Object)
    Return PickupBehavior(o)
End Function

