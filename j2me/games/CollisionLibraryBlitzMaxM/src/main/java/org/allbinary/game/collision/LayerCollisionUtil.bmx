' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses CollisionProcessor Features GameFeatureFactory OpenGLFeatureUtil Collision2DProcessor CollisionThreedProcessor AllBinaryLayer

Type LayerCollisionUtil Extends JObject
    Field collisionProcessor_LayerCollisionUtil_t:CollisionProcessor
    

    Method jinit_LayerCollisionUtil:LayerCollisionUtil()
        Local features_l:Features = Features_S.getInstance()
        Local gameFeatureFactory_l:GameFeatureFactory = GameFeatureFactory_S.getInstance()
        If OpenGLFeatureUtil_S.getInstance().isAnyThreed() And (Not features_l.isFeature(gameFeatureFactory_l.COLLISIONS_FORCED_TWO_DIMENSIONAL)) Then
            Self.collisionProcessor_LayerCollisionUtil_t = New CollisionThreedProcessor.jinit_CollisionThreedProcessor()
        Else
            Self.collisionProcessor_LayerCollisionUtil_t = New Collision2DProcessor.jinit_Collision2DProcessor()
        End If
        Return Self
    End Method
    

    Method isCollision:Int(myLayer:AllBinaryLayer, myLayer2:AllBinaryLayer)
        Return Self.collisionProcessor_LayerCollisionUtil_t.isCollision(myLayer, myLayer2)
    End Method
End Type

Type LayerCollisionUtil_S
    Global jinst:LayerCollisionUtil_S
    Field instance:LayerCollisionUtil

    Function jc:LayerCollisionUtil_S()
        If jinst = Null Then
            jinst = New LayerCollisionUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LayerCollisionUtil.jinit_LayerCollisionUtil()
    End Method
    

    Function getInstance:LayerCollisionUtil()
        Return LayerCollisionUtil_S.jc().instance
    End Function
End Type

