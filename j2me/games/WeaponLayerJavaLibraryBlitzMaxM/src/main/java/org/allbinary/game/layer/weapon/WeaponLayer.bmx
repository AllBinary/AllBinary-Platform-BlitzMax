' Generated Code Do Not Modify
' package org.allbinary.game.layer.weapon
' juses MultiPlayerGameLayer TickableInterface NullAnimationFactory Animation AllBinaryLayer NoScoreable ScoreableInterface Movement WeaponProperties BasicGroupFactory RemoteInfo Rectangle ViewPositionBase Exception CollidableWeaponBehavior CollidableBaseBehavior IndexedAnimation AllBinaryLayerManager GameConfigurationUtil DestroyedLayerProcessor Graphics GL

Type WeaponLayer Extends MultiPlayerGameLayer Implements TickableInterface
    Field animationInterface_WeaponLayer:Animation
    Field initAnimationInterface:Animation
    Field destroyedAnimationInterface_WeaponLayer:Animation
    Field sourceLayerInterface_WeaponLayer:AllBinaryLayer
    Field totalDamage:Int
    Field initDamage_WeaponLayer:Int
    Field destroyed_WeaponLayer:Int
    Field scoreableInterface_t:ScoreableInterface
    Field movement_WeaponLayer_t:Movement
    Field weaponProperties_WeaponLayer_t:WeaponProperties
    Field multiPlayerType_WeaponLayer:Int
    Field collidableWeaponBehavior_WeaponLayer_t:CollidableWeaponBehavior

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WeaponLayer()
        Self.animationInterface_WeaponLayer = NullAnimationFactory_S.getFactoryInstance().getInstance(0)
        Self.sourceLayerInterface_WeaponLayer = AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER
        Self.destroyed_WeaponLayer = True
        Self.scoreableInterface_t = NoScoreable_S.getInstance()
        Self.weaponProperties_WeaponLayer_t = WeaponProperties_S.jc().NULL_WEAPON_PROPERTIES
        Self.collidableWeaponBehavior_WeaponLayer_t = CollidableWeaponBehavior_S.getNullInstance()
    End Method
    

    Method jinit_WeaponLayer:WeaponLayer(name:String, remoteInfo_l:RemoteInfo, multiPlayerType:Int, movement_l:Movement, animationInterface:Animation, destroyedAnimationInterface:Animation, rectangle_l:Rectangle, viewPosition:ViewPositionBase)
        Self.jinit_MultiPlayerGameLayer(remoteInfo_l, BasicGroupFactory_S.getInstance().NONE_ARRAY, name, rectangle_l, viewPosition)
        Self.jfields_WeaponLayer()
        Self.initAnimationInterface = animationInterface
        Self.setAnimationInterface(animationInterface)
        Self.destroyedAnimationInterface_WeaponLayer = destroyedAnimationInterface
        Self.movement_WeaponLayer_t = movement_l
        Self.multiPlayerType_WeaponLayer = multiPlayerType
        Return Self
    End Method
    

    Method setCollidableInferface(collidableInferface:CollidableBaseBehavior)
        Super.setCollidableInferface(collidableInferface)
        Self.collidableWeaponBehavior_WeaponLayer_t = jcast_WeaponLayer_collidableweaponbehavior(Self.getCollidableInferface())
    End Method
    

    Method initXYZ(x:Int, y:Int, z:Int)
        Self.x = x
        Self.y = y
        Self.z = z
    End Method
    

    Method init(sourceLayerInterface:AllBinaryLayer, angle:Int, otherAngle:Int, weaponProperties_l:WeaponProperties, scoreable:ScoreableInterface)
        Self.setWeaponPropertiesP(weaponProperties_l)
        Self.setReadyForExplosion(False)
        Self.setAnimationInterface(Self.getInitAnimationInterfaceP())
        Self.setOwnerLayerInterface(sourceLayerInterface)
        Self.collidableWeaponBehavior_WeaponLayer_t.init(sourceLayerInterface)
        Self.setGroupInterfaces()
        If scoreable <> Null Then
            Self.scoreableInterface_t = scoreable
        End If
        Self.totalDamage = 0
        Self.initDamage_WeaponLayer = weaponProperties_l.getDamage()
        Self.setDestroyed(False)
        Self.movement_WeaponLayer_t.init(weaponProperties_l.getSpeed(), angle, otherAngle)
    End Method
    

    Method setGroupInterfaces()
        Local basicGroupFactory_l:BasicGroupFactory = BasicGroupFactory_S.getInstance()
        If Group(JR.agetO(Self.sourceLayerInterface_WeaponLayer.getGroupInterface(), 0)) = basicGroupFactory_l.ENEMY Then
            Self.setGroupInterface(basicGroupFactory_l.ENEMY_ARRAY)
        Else
            Self.setGroupInterface(Self.sourceLayerInterface_WeaponLayer.getGroupInterface())
        End If
    End Method
    

    Method processTick(allBinaryLayerManager_l:AllBinaryLayerManager)
        If Self.isExhausted() And (Not Self.isDestroyed()) Then
            If Self.isReadyForExplosion() Then
                Local indexedAnimationInterface:IndexedAnimation = IndexedAnimation(Self.getAnimationInterface())
                Local currentFrame:Int = indexedAnimationInterface.getFrame()
                If currentFrame < (indexedAnimationInterface.getAnimationSize() - 1) Then
                    indexedAnimationInterface.nextFrame()
                Else
                    Self.setDestroyed(True)
                End If
            Else
                Local collidableWeaponBehavior_l:CollidableWeaponBehavior = jcast_WeaponLayer_collidableweaponbehavior(Self.getCollidableInferface())
                If collidableWeaponBehavior_l.isCollided() Then
                    Self.setAnimationInterface(Self.destroyedAnimationInterface_WeaponLayer)
                    Self.getMovement().stop()
                    Self.setReadyForExplosion(True)
                Else
                    Self.setDestroyed(True)
                End If
            End If
        End If
        Self.movement_WeaponLayer_t.process(Self)
        Self.totalDamage :+ Self.weaponProperties_WeaponLayer_t.getDissipation()
    End Method
    

    Method isDestroyed:Int()
        Return Self.destroyed_WeaponLayer
    End Method
    

    Method damage(damage:Int, damageType:Int)
        Self.totalDamage :+ damage * damage
    End Method
    

    Method givePoints(total:Int)
        Self.scoreableInterface_t.addPoints(GameConfigurationUtil_S.getInstance().getCompetitionValue() * total)
    End Method
    

    Method isExhausted:Int()
        If (Self.totalDamage > Self.getInitDamage()) Or (Self.totalDamage < 0) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method getDamage:Int(damageType:Int)
        If (Not Self.isExhausted()) Then
            Local total:Int = Self.getInitDamage() - Self.totalDamage
            Self.givePoints(total)
            Return total
        End If
        Return 0
    End Method
    

    Method setDestroyed(destroyed:Int)
        Self.destroyed_WeaponLayer = destroyed
        If Self.isDestroyed() Then
            Self.scoreableInterface_t = NoScoreable_S.getInstance()
            DestroyedLayerProcessor_S.getInstance().add(Self)
        End If
    End Method
    

    Method getInitDamage:Int()
        Return Self.initDamage_WeaponLayer
    End Method
    

    Method setAnimationInterface(animationInterface:Animation)
        Self.animationInterface_WeaponLayer = animationInterface
    End Method
    

    Method getAnimationInterface:Animation()
        Return Self.animationInterface_WeaponLayer
    End Method
    

    Method getInitAnimationInterfaceP:Animation()
        Return Self.initAnimationInterface
    End Method
    

    Method setInitAnimationInterfaceP(initAnimationInterface:Animation)
        Self.initAnimationInterface = initAnimationInterface
    End Method
    

    Method getDestroyedAnimationInterface:Animation()
        Return Self.destroyedAnimationInterface_WeaponLayer
    End Method
    

    Method getOwnerLayerInterface:AllBinaryLayer()
        Return Self.sourceLayerInterface_WeaponLayer
    End Method
    

    Method setOwnerLayerInterface(sourceLayerInterface:AllBinaryLayer)
        Self.sourceLayerInterface_WeaponLayer = sourceLayerInterface
    End Method
    

    Method paint(graphics_l:Graphics)
        Local viewPosition:ViewPositionBase = Self.getViewPosition()
        Local jhaN78357:Int = viewPosition.getX() - Self.getHalfWidth(); Self.animationInterface_WeaponLayer.paintXY(graphics_l, jhaN78357, viewPosition.getY() - Self.getHalfHeight())
    End Method
    

    Method paintThreed(graphics_l:Graphics)
        Local viewPosition:ViewPositionBase = Self.getViewPosition()
        Local jhaN78560:Int = viewPosition.getX() - Self.getHalfWidth(); Local jhaN78592:Int = viewPosition.getY() - Self.getHalfHeight(); Self.animationInterface_WeaponLayer.paintThreedXYZ(graphics_l, jhaN78560, jhaN78592, viewPosition.getZ() - Self.getHalfDepth())
    End Method
    

    Method getMovement:Movement()
        Return Self.movement_WeaponLayer_t
    End Method
    

    Method setMovement(movement_l:Movement)
        Self.movement_WeaponLayer_t = movement_l
    End Method
    

    Method getType:Int()
        Return WeaponLayer_S.getStaticType()
    End Method
    

    Method getMultiPlayerType:Int()
        Return Self.multiPlayerType_WeaponLayer
    End Method
    

    Method setWeaponPropertiesP(weaponProperties_l:WeaponProperties)
        Self.weaponProperties_WeaponLayer_t = weaponProperties_l
    End Method
    

    Method getWeaponPropertiesP:WeaponProperties()
        Return Self.weaponProperties_WeaponLayer_t
    End Method
    

    Method implmentsTickableInterface:Int()
        Return True
    End Method
    

    Method set(gl_l:GL)
        Self.initAnimationInterface.set(gl_l)
    End Method
End Type

Type WeaponLayer_S
    Global jinst:WeaponLayer_S

    Function jc:WeaponLayer_S()
        If jinst = Null Then
            jinst = New WeaponLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getStaticType:Int()
        Return 0
    End Function
End Type

Function jcast_WeaponLayer_collidableweaponbehavior:CollidableWeaponBehavior(o:Object)
    Return CollidableWeaponBehavior(o)
End Function

