' Generated Code Do Not Modify
' package org.allbinary.game.physics.friction
' juses

Type FrictionData Extends JObject
    

    Method jinit_FrictionData:FrictionData()
        Return Self
    End Method
End Type

Type FrictionData_S
    Global jinst:FrictionData_S
    Field FRICTION_DENOMINATOR:Int

    Function jc:FrictionData_S()
        If jinst = Null Then
            jinst = New FrictionData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.FRICTION_DENOMINATOR = 100
    End Method
    

    Function getFrictionDenominator:Int()
        Return FrictionData_S.jc().FRICTION_DENOMINATOR
    End Function
End Type

