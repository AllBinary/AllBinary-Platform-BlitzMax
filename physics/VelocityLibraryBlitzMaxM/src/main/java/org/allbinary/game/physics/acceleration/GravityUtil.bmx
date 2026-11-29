' Generated Code Do Not Modify
' package org.allbinary.game.physics.acceleration
' juses BasicVelocityProperties

Type GravityUtil Extends JObject
    Field GAME_GRAVITY_VELOCITY:Int
    Field MAX_GAME_VELOCITY:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GravityUtil()
        Self.GAME_GRAVITY_VELOCITY = 1800
        Self.MAX_GAME_VELOCITY = 18000
    End Method

    Method jinit_GravityUtil:GravityUtil()
        Self.jfields_GravityUtil()
        Return Self
    End Method
    

    Method process(velocityProperties:BasicVelocityProperties, customGravity:Int)
        velocityProperties.getVelocityYBasicDecimalP().addint(customGravity)
    End Method
End Type

Type GravityUtil_S
    Global jinst:GravityUtil_S
    Field instance:GravityUtil

    Function jc:GravityUtil_S()
        If jinst = Null Then
            jinst = New GravityUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GravityUtil.jinit_GravityUtil()
    End Method
    

    Function getInstance:GravityUtil()
        Return GravityUtil_S.jc().instance
    End Function
End Type

