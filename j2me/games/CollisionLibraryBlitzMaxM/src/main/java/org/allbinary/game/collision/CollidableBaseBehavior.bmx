' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses CollidableInterface LogUtil CommonStrings LayerCollisionUtil CollidableCompositeLayer Exception StringMaker CommonLabels AllBinaryLayer CollidableInterfaceCompositeInterface Graphics CollisionTypeFactory CollisionType

Type CollidableBaseBehavior Extends JObject Implements CollidableInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field layerCollisionUtil_t:LayerCollisionUtil
    Field collidable_CollidableBaseBehavior:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CollidableBaseBehavior()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.layerCollisionUtil_t = LayerCollisionUtil_S.getInstance()
        Self.collidable_CollidableBaseBehavior = True
    End Method
    

    Method jinit_CollidableBaseBehavior:CollidableBaseBehavior(collidable:Int)
        Self.jfields_CollidableBaseBehavior()
        Self.collidable_CollidableBaseBehavior = collidable
        Return Self
    End Method
    

    Method update()
    End Method
    

    Method getName:String()
        Return JR.className(Self)
    End Method
    

    Method setCollidable(collidable:Int)
        Self.collidable_CollidableBaseBehavior = collidable
    End Method
    

    Method isCollidable:Int(ownerLayer:CollidableCompositeLayer)
        Return Self.collidable_CollidableBaseBehavior
    End Method
    

    Method collide(ownerLayer:CollidableCompositeLayer, allbinaryCollidableLayer:CollidableCompositeLayer)
        Throw New Exception.jinit_Exception(New StringMaker.jinit_StringMaker().append(Self.commonStrings_t.NOT_IMPLEMENTED).append(CommonLabels_S.getInstance().COLON_SEP).append(JR.className(Self)).toString())
    End Method
    

    Method isCollision:Int(ownerLayer:CollidableCompositeLayer, collisionLayer:CollidableCompositeLayer)
        Return Self.layerCollisionUtil_t.isCollision(ownerLayer, collisionLayer)
    End Method
    

    Method isCollisionInterface:Int(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface_l:CollidableInterfaceCompositeInterface)
        Return Self.layerCollisionUtil_t.isCollision(ownerLayer, AllBinaryLayer(collidableInterfaceCompositeInterface_l))
    End Method
    

    Method collideInterface(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface_l:CollidableInterfaceCompositeInterface)
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method paint(ownerLayer:CollidableCompositeLayer, graphics_l:Graphics)
    End Method
    

    Method getCollisionTypeWith:CollisionType(layerInterface:AllBinaryLayer)
        Return CollisionTypeFactory_S.getInstance().NONE
    End Method
End Type

Type CollidableBaseBehavior_S
    Global jinst:CollidableBaseBehavior_S

    Function jc:CollidableBaseBehavior_S()
        If jinst = Null Then
            jinst = New CollidableBaseBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

