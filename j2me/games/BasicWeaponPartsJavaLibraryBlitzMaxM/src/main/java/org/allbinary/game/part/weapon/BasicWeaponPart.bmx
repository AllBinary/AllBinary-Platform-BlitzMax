' Generated Code Do Not Modify
' package org.allbinary.game.part.weapon
' juses PartInterface SalvoInterface AllBinaryLayer WeaponProperties NoScoreable RelativeRelationship Animation NullAnimationFactory ScoreableInterface AllBinaryLayerManager Exception CommonStrings ViewPositionBase Graphics

Type BasicWeaponPart Extends JObject Implements PartInterface, SalvoInterface
    Field animationInterface_BasicWeaponPart:Animation
    Field ownerLayerInterface_BasicWeaponPart:AllBinaryLayer
    Field weaponProperties_BasicWeaponPart_t:WeaponProperties
    Field scoreableInterface_BasicWeaponPart_t:ScoreableInterface
    Field relativeRelationship_t:RelativeRelationship

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicWeaponPart()
        Self.animationInterface_BasicWeaponPart = NullAnimationFactory_S.getFactoryInstance().getInstance(0)
        Self.ownerLayerInterface_BasicWeaponPart = AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER
        Self.weaponProperties_BasicWeaponPart_t = WeaponProperties_S.jc().NULL_WEAPON_PROPERTIES
        Self.scoreableInterface_BasicWeaponPart_t = NoScoreable_S.getInstance()
        Self.relativeRelationship_t = RelativeRelationship_S.jc().NULL_RELATIVE_RELATIONSHIP
    End Method
    

    Method jinit_BasicWeaponPart:BasicWeaponPart(animationInterface:Animation, sourceLayerInterface:AllBinaryLayer, weaponProperties_l:WeaponProperties, scoreableInterface_l:ScoreableInterface, relativeRelationship_l:RelativeRelationship)
        Self.jfields_BasicWeaponPart()
        Self.init(sourceLayerInterface, weaponProperties_l, scoreableInterface_l, relativeRelationship_l)
        Self.setAnimationInterface(animationInterface)
        Return Self
    End Method
    

    Method init(sourceLayerInterface:AllBinaryLayer, weaponProperties_l:WeaponProperties, scoreableInterface_l:ScoreableInterface, relativeRelationship_l:RelativeRelationship)
        Self.setOwnerLayerInterface(sourceLayerInterface)
        Self.setWeaponProperties(weaponProperties_l)
        Self.scoreableInterface_BasicWeaponPart_t = scoreableInterface_l
        Self.relativeRelationship_t = relativeRelationship_l
    End Method
    

    Method process(allbinaryLayerManager_l:AllBinaryLayerManager, angle:Int, otherAngle:Int)
        Self.processScore(allbinaryLayerManager_l, angle, otherAngle, Self.getWeaponProperties(), Self.scoreableInterface_BasicWeaponPart_t)
    End Method
    

    Method processScore(allbinaryLayerManager_l:AllBinaryLayerManager, angle:Int, otherAngle:Int, weaponProperties_l:WeaponProperties, scoreableInterface_l:ScoreableInterface)
        Throw New Exception.jinit_Exception(CommonStrings_S.getInstance().NOT_IMPLEMENTED)
    End Method
    

    Method getOwnerLayerInterface:AllBinaryLayer()
        Return Self.ownerLayerInterface_BasicWeaponPart
    End Method
    

    Method setOwnerLayerInterface(ownerLayerInterface:AllBinaryLayer)
        Self.ownerLayerInterface_BasicWeaponPart = ownerLayerInterface
    End Method
    

    Method getAnimationInterface:Animation()
        Return Self.animationInterface_BasicWeaponPart
    End Method
    

    Method setAnimationInterface(animationInterface:Animation)
        Self.animationInterface_BasicWeaponPart = animationInterface
    End Method
    

    Method paint(graphics_l:Graphics)
        Local viewPosition:ViewPositionBase = Self.getOwnerLayerInterface().getViewPosition()
        Local viewX:Int = viewPosition.getX()
        Local viewY:Int = viewPosition.getY()
        Self.animationInterface_BasicWeaponPart.paintXY(graphics_l, viewX, viewY)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
    End Method
    

    Method getWeaponProperties:WeaponProperties()
        Return Self.weaponProperties_BasicWeaponPart_t
    End Method
    

    Method setWeaponProperties(weaponProperties_l:WeaponProperties)
        Self.weaponProperties_BasicWeaponPart_t = weaponProperties_l
    End Method
End Type

Type BasicWeaponPart_S
    Global jinst:BasicWeaponPart_S
    Field NULL_BASIC_WEAPON_PART:BasicWeaponPart

    Function jc:BasicWeaponPart_S()
        If jinst = Null Then
            jinst = New BasicWeaponPart_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_BASIC_WEAPON_PART = BasicWeaponPart_S.createBasicWeaponPart(NullAnimationFactory_S.getFactoryInstance().getInstance(0))
    End Method
    

    Function createBasicWeaponPart:BasicWeaponPart(animationInterface:Animation)
        Return New BasicWeaponPart.jinit_BasicWeaponPart(animationInterface, AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER, WeaponProperties_S.jc().NULL_WEAPON_PROPERTIES, NoScoreable_S.getInstance(), RelativeRelationship_S.jc().NULL_RELATIVE_RELATIONSHIP)
    End Function
End Type

