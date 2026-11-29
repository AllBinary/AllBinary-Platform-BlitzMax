' Generated Code Do Not Modify
' package org.allbinary.game.behavior.topview
' juses FrictionProperties FrictionData

Type CharacterFrictionProperties Extends FrictionProperties
    Field WATER_FRICTION_NOMINATOR_CharacterFrictionProperties:Int
    Field AIR_FRICTION_NOMINATOR_CharacterFrictionProperties:Int
    Field COLLISION_FRICTION_NOMINATOR_CharacterFrictionProperties:Int
    

    Method jinit_CharacterFrictionProperties:CharacterFrictionProperties(airFriction:Int, waterFriction:Int, collisionFriction:Int)
        Self.jinit_FrictionProperties()
        Self.AIR_FRICTION_NOMINATOR_CharacterFrictionProperties = FrictionData_S.getFrictionDenominator() - airFriction
        Self.COLLISION_FRICTION_NOMINATOR_CharacterFrictionProperties = FrictionData_S.getFrictionDenominator() - collisionFriction
        Self.WATER_FRICTION_NOMINATOR_CharacterFrictionProperties = FrictionData_S.getFrictionDenominator() - waterFriction
        Return Self
    End Method
    

    Method getWATER_FRICTION_NOMINATOR:Int()
        Return Self.WATER_FRICTION_NOMINATOR_CharacterFrictionProperties
    End Method
    

    Method getAIR_FRICTION_NOMINATOR:Int()
        Return Self.AIR_FRICTION_NOMINATOR_CharacterFrictionProperties
    End Method
    

    Method getCOLLISION_FRICTION_NOMINATOR:Int()
        Return Self.COLLISION_FRICTION_NOMINATOR_CharacterFrictionProperties
    End Method
End Type

Type CharacterFrictionProperties_S
    Global jinst:CharacterFrictionProperties_S

    Function jc:CharacterFrictionProperties_S()
        If jinst = Null Then
            jinst = New CharacterFrictionProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

