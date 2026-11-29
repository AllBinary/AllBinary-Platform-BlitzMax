' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses PickedUpLayerType StringUtil

Type PickedUpLayerTypeFactory Extends JObject
    Field NONE:PickedUpLayerType
    Field BEAM:PickedUpLayerType
    Field MINE:PickedUpLayerType
    Field PROJECTILE:PickedUpLayerType
    Field ENHANCEMENT:PickedUpLayerType
    Field MORPH:PickedUpLayerType
    Field PART:PickedUpLayerType
    Field HEAL:PickedUpLayerType
    Field LIFE:PickedUpLayerType
    Field POINTS:PickedUpLayerType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PickedUpLayerTypeFactory()
        Self.NONE = New PickedUpLayerType.jinit_PickedUpLayerType(StringUtil_S.getInstance().NULL_STRING)
        Self.BEAM = New PickedUpLayerType.jinit_PickedUpLayerType("BEAM")
        Self.MINE = New PickedUpLayerType.jinit_PickedUpLayerType("MINE")
        Self.PROJECTILE = New PickedUpLayerType.jinit_PickedUpLayerType("PROJECTILE")
        Self.ENHANCEMENT = New PickedUpLayerType.jinit_PickedUpLayerType("Enhancement")
        Self.MORPH = New PickedUpLayerType.jinit_PickedUpLayerType("Morph")
        Self.PART = New PickedUpLayerType.jinit_PickedUpLayerType("Part")
        Self.HEAL = New PickedUpLayerType.jinit_PickedUpLayerType("Heal")
        Self.LIFE = New PickedUpLayerType.jinit_PickedUpLayerType("Life")
        Self.POINTS = New PickedUpLayerType.jinit_PickedUpLayerType("Points")
    End Method

    Method jinit_PickedUpLayerTypeFactory:PickedUpLayerTypeFactory()
        Self.jfields_PickedUpLayerTypeFactory()
        Return Self
    End Method
End Type

Type PickedUpLayerTypeFactory_S
    Global jinst:PickedUpLayerTypeFactory_S
    Field instance:PickedUpLayerTypeFactory

    Function jc:PickedUpLayerTypeFactory_S()
        If jinst = Null Then
            jinst = New PickedUpLayerTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PickedUpLayerTypeFactory.jinit_PickedUpLayerTypeFactory()
    End Method
    

    Function getInstance:PickedUpLayerTypeFactory()
        Return PickedUpLayerTypeFactory_S.jc().instance
    End Function
End Type

