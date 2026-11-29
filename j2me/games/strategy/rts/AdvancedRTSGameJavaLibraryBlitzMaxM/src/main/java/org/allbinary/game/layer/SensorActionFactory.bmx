' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses SensorAction

Type SensorActionFactory Extends JObject
    Field ATTACK:SensorAction
    Field EVADE:SensorAction

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SensorActionFactory()
        Self.ATTACK = New SensorAction.jinit_SensorAction("Attack")
        Self.EVADE = New SensorAction.jinit_SensorAction("Evade")
    End Method
    

    Method jinit_SensorActionFactory:SensorActionFactory()
        Self.jfields_SensorActionFactory()
        Return Self
    End Method
End Type

Type SensorActionFactory_S
    Global jinst:SensorActionFactory_S
    Field instance:SensorActionFactory

    Function jc:SensorActionFactory_S()
        If jinst = Null Then
            jinst = New SensorActionFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SensorActionFactory.jinit_SensorActionFactory()
    End Method
    

    Function getInstance:SensorActionFactory()
        Return SensorActionFactory_S.jc().instance
    End Function
End Type

