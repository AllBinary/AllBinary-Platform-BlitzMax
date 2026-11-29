' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses J2MEGameInputMapping NormalJ2MEDefaultGameInputMapping InputToGameKeyMapping

Type NormalJ2MEGameInputMapping Extends J2MEGameInputMapping

    Method jinit_NormalJ2MEGameInputMapping:NormalJ2MEGameInputMapping()
        Self.jinit_J2MEGameInputMapping()
        Return Self
    End Method
    

    Method getDefault:InputToGameKeyMapping()
        Return New NormalJ2MEDefaultGameInputMapping.jinit_NormalJ2MEDefaultGameInputMapping().getInputMapping()
    End Method
End Type

Type NormalJ2MEGameInputMapping_S
    Global jinst:NormalJ2MEGameInputMapping_S

    Function jc:NormalJ2MEGameInputMapping_S()
        If jinst = Null Then
            jinst = New NormalJ2MEGameInputMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

