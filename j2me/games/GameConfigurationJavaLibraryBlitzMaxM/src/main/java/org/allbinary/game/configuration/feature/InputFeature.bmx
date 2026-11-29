' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses Feature

Type InputFeature Extends Feature
    

    Method jinit_InputFeature:InputFeature(name:String)
        Self.jinit_Feature(name)
        Return Self
    End Method
End Type

Type InputFeature_S
    Global jinst:InputFeature_S

    Function jc:InputFeature_S()
        If jinst = Null Then
            jinst = New InputFeature_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

