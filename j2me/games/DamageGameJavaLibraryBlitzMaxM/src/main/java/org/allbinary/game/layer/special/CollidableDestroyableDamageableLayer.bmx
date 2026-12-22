' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses CollidableCompositeLayer DestroyableInterface DamageableInterface PickupCompositeInterface SpecialGameInputInterface NullUtil BasicGroupFactory StringUtil RectangleFactory ViewPositionBase Group PartInterfaceUtil PartInterface PickupBehavior AllBinaryGameLayerManager CollidableNeverCollideBehaviorFactory Rectangle Exception Graphics RuntimeException AllBinaryLayerManager GameKeyEvent DestroyedEvent PickedUpLayerInterfaceFactoryInterface CommonSeps PositionStrings StringMaker

Type CollidableDestroyableDamageableLayer Extends CollidableCompositeLayer Implements DestroyableInterface, DamageableInterface, PickupCompositeInterface, SpecialGameInputInterface
    Field groupInterface_CollidableDestroyableDamageableLayer:Group[]
    Field readyForExplosion_CollidableDestroyableDamageableLayer:Int
    Field initWidth_CollidableDestroyableDamageableLayer:Int
    Field initHeight_CollidableDestroyableDamageableLayer:Int
    Field initX_CollidableDestroyableDamageableLayer:Int
    Field initY_CollidableDestroyableDamageableLayer:Int
    Field initZ_CollidableDestroyableDamageableLayer:Int
    Field partInterfaceArrayP:PartInterface[]
    Field pickupBehavior_CollidableDestroyableDamageableLayer_t:PickupBehavior
    Field allBinaryGameLayerManagerP:AllBinaryGameLayerManager
    Field isDraggable:Int
    Field isDragged:Int
    Field isDropped:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CollidableDestroyableDamageableLayer()
        Self.partInterfaceArrayP = PartInterfaceUtil_S.getZeroArray()
        Self.allBinaryGameLayerManagerP = AllBinaryGameLayerManager_S.getNullInstance()
        Self.isDraggable = False
        Self.isDragged = False
        Self.isDropped = False
    End Method
    

    Method jinit_CollidableDestroyableDamageableLayer:CollidableDestroyableDamageableLayer(groupInterface:Group[], name:String, layerInfo:Rectangle, viewPosition:ViewPositionBase)
        Self.jinit_CollidableCompositeLayer(name, layerInfo, viewPosition, CollidableNeverCollideBehaviorFactory_S.getInstance())
        Self.jfields_CollidableDestroyableDamageableLayer()
        Self.initWidth_CollidableDestroyableDamageableLayer = layerInfo.getWidth()
        Self.initHeight_CollidableDestroyableDamageableLayer = layerInfo.getHeight()
        Self.groupInterface_CollidableDestroyableDamageableLayer = groupInterface
        Self.pickupBehavior_CollidableDestroyableDamageableLayer_t = PickupBehavior_S.getNullInstance()
        Return Self
    End Method
    

    Method initPosition()
        Self.setPosition(Self.initX_CollidableDestroyableDamageableLayer, Self.initY_CollidableDestroyableDamageableLayer, Self.initZ_CollidableDestroyableDamageableLayer)
    End Method
    

    Method initPositionXYZ(x:Int, y:Int, z:Int)
        Self.initX_CollidableDestroyableDamageableLayer = x
        Self.initY_CollidableDestroyableDamageableLayer = y
        Self.initZ_CollidableDestroyableDamageableLayer = z
    End Method
    

    Method paint(graphics_l:Graphics)
        Super.paint(graphics_l)
    End Method
    

    Method damage(damage:Int, damageType:Int)
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method getDamage:Int(damageType:Int)
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method isDestroyed:Int()
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method getGroupInterface:Group[]()
        Return Self.groupInterface_CollidableDestroyableDamageableLayer
    End Method
    

    Method setGroupInterface(teamInterface:Group[])
        Self.groupInterface_CollidableDestroyableDamageableLayer = teamInterface
    End Method
    

    Method setAllBinaryGameLayerManager(allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
        Self.allBinaryGameLayerManagerP = allBinaryGameLayerManager_l
        If Self.allBinaryGameLayerManagerP = Null Then
            Throw New RuntimeException.jinit_RuntimeException()
        End If
    End Method
    

    Method isReadyForExplosion:Int()
        Return Self.readyForExplosion_CollidableDestroyableDamageableLayer
    End Method
    

    Method setReadyForExplosion(isReadyForExplosion:Int)
        Self.readyForExplosion_CollidableDestroyableDamageableLayer = isReadyForExplosion
    End Method
    

    Method getInitWidth:Int()
        Return Self.initWidth_CollidableDestroyableDamageableLayer
    End Method
    

    Method getInitHeight:Int()
        Return Self.initHeight_CollidableDestroyableDamageableLayer
    End Method
    

    Method getInitX:Int()
        Return Self.initX_CollidableDestroyableDamageableLayer
    End Method
    

    Method getInitY:Int()
        Return Self.initY_CollidableDestroyableDamageableLayer
    End Method
    

    Method up()
    End Method
    

    Method down()
    End Method
    

    Method right()
    End Method
    

    Method left()
    End Method
    

    Method strafeLeft()
    End Method
    

    Method strafeRight()
    End Method
    

    Method fire(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    End Method
    

    Method special1(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    End Method
    

    Method special2(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    End Method
    

    Method special3(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    End Method
    

    Method special4(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    End Method
    

    Method special5(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    End Method
    

    Method upAnalog(yAnalogValue:Int)
    End Method
    

    Method downAnalog(yAnalogValue:Int)
    End Method
    

    Method rightAnalog(xAnalogValue:Int)
    End Method
    

    Method leftAnalog(xAnalogValue:Int)
    End Method
    

    Method rightTrigger(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent, xAnalogValue:Int)
    End Method
    

    Method leftTrigger(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent, xAnalogValue:Int)
    End Method
    

    Method onDestroyed(destroyedEvent_l:DestroyedEvent)
    End Method
    

    Method getPickupBehavior:PickupBehavior()
        Return Self.pickupBehavior_CollidableDestroyableDamageableLayer_t
    End Method
    

    Method setPickupBehavior(pickupBehavior_l:PickupBehavior)
        Self.pickupBehavior_CollidableDestroyableDamageableLayer_t = pickupBehavior_l
    End Method
    

    Method addPart(pickedUpLayerInterfaceFactoryInterface_l:PickedUpLayerInterfaceFactoryInterface)
    End Method
    

    Method setPartInterfaceArray(partInterfaceArray:PartInterface[])
        Self.partInterfaceArrayP = partInterfaceArray
    End Method
    

    Method getPartInterfaceArray:PartInterface[]()
        Return Self.partInterfaceArrayP
    End Method
    

    Method toStringAppend(stringBuffer:StringMaker)
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Local positionStrings_l:PositionStrings = PositionStrings_S.getInstance()
        Super.toStringAppend(stringBuffer)
        stringBuffer.append(commonSeps_l.NEW_LINE)
        Local groupInterfaceArray:Group[] = Self.getGroupInterface()
        Local size:Int = groupInterfaceArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            stringBuffer.append(groupInterfaceArray[index].toString())
            stringBuffer.append(commonSeps_l.COMMA)
                index :+ 1
            Wend
        End If
        Local pickupBehavior_l:PickupBehavior = Self.getPickupBehavior()
        If pickupBehavior_l <> Null Then
            stringBuffer.append(commonSeps_l.NEW_LINE)
            stringBuffer.append(pickupBehavior_l.toString())
        End If
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append(CollidableDestroyableDamageableLayer_S.jc().READYFOREXPLOSION)
        stringBuffer.appendboolean(Self.readyForExplosion_CollidableDestroyableDamageableLayer)
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append(Self.commonStrings_t.INIT)
        stringBuffer.append(commonSeps_l.SPACE)
        stringBuffer.append(positionStrings_l.X_LABEL)
        stringBuffer.appendint(Self.initX_CollidableDestroyableDamageableLayer)
        stringBuffer.append(positionStrings_l.Y_LABEL)
        stringBuffer.appendint(Self.initX_CollidableDestroyableDamageableLayer)
        stringBuffer.append(positionStrings_l.Z_LABEL)
        stringBuffer.appendint(Self.initZ_CollidableDestroyableDamageableLayer)
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Self.toStringAppend(stringBuffer)
        Return stringBuffer.toString()
    End Method
End Type

Type CollidableDestroyableDamageableLayer_S
    Global jinst:CollidableDestroyableDamageableLayer_S
    Field NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER:Object
    Field READYFOREXPLOSION:String

    Function jc:CollidableDestroyableDamageableLayer_S()
        If jinst = Null Then
            jinst = New CollidableDestroyableDamageableLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = NullUtil_S.getInstance().NULL_OBJECT
        Self.READYFOREXPLOSION = "ReadyForExplosion: "
    End Method
    

    Function getNullInstance:CollidableDestroyableDamageableLayer()
        If CollidableDestroyableDamageableLayer_S.jc().NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = NullUtil_S.getInstance().NULL_OBJECT Then
            Local jhaN78010:Group[] = BasicGroupFactory_S.getInstance().NONE_ARRAY; CollidableDestroyableDamageableLayer_S.jc().NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = New CollidableDestroyableDamageableLayer.jinit_CollidableDestroyableDamageableLayer(jhaN78010, StringUtil_S.getInstance().EMPTY_STRING, RectangleFactory_S.jc().SINGLETON, ViewPositionBase_S.jc().NULL_VIEW_POSITION)
        End If
        Return CollidableDestroyableDamageableLayer(CollidableDestroyableDamageableLayer_S.jc().NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER)
    End Function
End Type

