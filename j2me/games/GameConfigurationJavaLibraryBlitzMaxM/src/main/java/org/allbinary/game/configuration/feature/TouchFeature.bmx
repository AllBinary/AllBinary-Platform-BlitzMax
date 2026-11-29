' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses Feature

Type TouchFeature Extends Feature
    

    Method jinit_TouchFeature:TouchFeature(name:String)
        Self.jinit_Feature(name)
        Return Self
    End Method
End Type

Type TouchFeature_S
    Global jinst:TouchFeature_S

    Function jc:TouchFeature_S()
        If jinst = Null Then
            jinst = New TouchFeature_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

