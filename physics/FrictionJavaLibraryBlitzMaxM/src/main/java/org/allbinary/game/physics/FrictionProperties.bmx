' Generated Code Do Not Modify
' package org.allbinary.game.physics
' juses DragVelocityBehavior FrictionData VelocityProperties

Type FrictionProperties Extends JObject
    

    Method jinit_FrictionProperties:FrictionProperties()
        Return Self
    End Method
    

    Method friction(velocityProperties_l:VelocityProperties, nominator:Int)
        DragVelocityBehavior_S.jc().instance.reduce(velocityProperties_l, nominator, FrictionData_S.getFrictionDenominator())
    End Method
End Type

Type FrictionProperties_S
    Global jinst:FrictionProperties_S

    Function jc:FrictionProperties_S()
        If jinst = Null Then
            jinst = New FrictionProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

