' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses J2MEGameInputMapping MotionJ2MEDefaultGameInputMapping InputToGameKeyMapping

Type MotionJ2MEGameInputMapping Extends J2MEGameInputMapping

    Method jinit_MotionJ2MEGameInputMapping:MotionJ2MEGameInputMapping()
        Self.jinit_J2MEGameInputMapping()
        Return Self
    End Method
    

    Method getDefault:InputToGameKeyMapping()
        Return New MotionJ2MEDefaultGameInputMapping.jinit_MotionJ2MEDefaultGameInputMapping().getInputMapping()
    End Method
End Type

Type MotionJ2MEGameInputMapping_S
    Global jinst:MotionJ2MEGameInputMapping_S

    Function jc:MotionJ2MEGameInputMapping_S()
        If jinst = Null Then
            jinst = New MotionJ2MEGameInputMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

