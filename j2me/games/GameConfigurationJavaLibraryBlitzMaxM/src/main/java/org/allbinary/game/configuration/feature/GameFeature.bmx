' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses Feature

Type GameFeature Extends Feature
    

    Method jinit_GameFeature:GameFeature(name:String)
        Self.jinit_Feature(name)
        Return Self
    End Method
End Type

Type GameFeature_S
    Global jinst:GameFeature_S

    Function jc:GameFeature_S()
        If jinst = Null Then
            jinst = New GameFeature_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

