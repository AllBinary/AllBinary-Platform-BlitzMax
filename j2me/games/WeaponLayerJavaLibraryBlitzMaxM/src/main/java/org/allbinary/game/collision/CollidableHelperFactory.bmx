' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses Features GameFeatureFactory SourceCollisionHelper AllBinaryLayer CollisionHelper

Type CollidableHelperFactory Extends JObject

    Method jinit_CollidableHelperFactory:CollidableHelperFactory()
        Return Self
    End Method
End Type

Type CollidableHelperFactory_S
    Global jinst:CollidableHelperFactory_S

    Function jc:CollidableHelperFactory_S()
        If jinst = Null Then
            jinst = New CollidableHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:CollisionHelper()
        If Features_S.getInstance().isFeature(GameFeatureFactory_S.getInstance().COLLISIONS_WITH_SOURCE) Then
            Return New CollisionHelper.jinit_CollisionHelper(AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER)
        Else
            Return New SourceCollisionHelper.jinit_SourceCollisionHelper(AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER)
        End If
        Return Null
    End Function
End Type

