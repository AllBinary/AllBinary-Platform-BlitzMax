' Generated Code Do Not Modify
' package org.allbinary.game.physics.velocity
' juses BasicVelocityProperties

Type VelocityBehaviorBase Extends JObject

    Method jinit_VelocityBehaviorBase:VelocityBehaviorBase()
        Return Self
    End Method
    

    Method reduce(velocityProperties:BasicVelocityProperties, nominator:Int, denominator:Int)
    End Method
    

    Method reduceX(velocityProperties:BasicVelocityProperties, nominator:Int, denominator:Int)
    End Method
    

    Method reduceY(velocityProperties:BasicVelocityProperties, nominator:Int, denominator:Int)
    End Method
End Type

Type VelocityBehaviorBase_S
    Global jinst:VelocityBehaviorBase_S

    Function jc:VelocityBehaviorBase_S()
        If jinst = Null Then
            jinst = New VelocityBehaviorBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

