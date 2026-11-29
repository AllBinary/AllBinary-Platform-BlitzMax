' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses Exception

Interface GameFeatureControlledInterface
    Method init(level:Int)
    Method isFeature:Int()
    Method isLoadingLevel:Int(level:Int)
End Interface

Type GameFeatureControlledInterface_S
    Global jinst:GameFeatureControlledInterface_S

    Function jc:GameFeatureControlledInterface_S()
        If jinst = Null Then
            jinst = New GameFeatureControlledInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

