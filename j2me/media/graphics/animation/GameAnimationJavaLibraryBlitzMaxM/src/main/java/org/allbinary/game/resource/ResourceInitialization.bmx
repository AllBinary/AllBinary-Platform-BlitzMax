' Generated Code Do Not Modify
' package org.allbinary.game.resource
' juses Init

Type ResourceInitialization Extends Init

    Method jinit_ResourceInitialization:ResourceInitialization()
        Self.jinit_Init()
        Return Self
    End Method
End Type

Type ResourceInitialization_S
    Global jinst:ResourceInitialization_S

    Function jc:ResourceInitialization_S()
        If jinst = Null Then
            jinst = New ResourceInitialization_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

