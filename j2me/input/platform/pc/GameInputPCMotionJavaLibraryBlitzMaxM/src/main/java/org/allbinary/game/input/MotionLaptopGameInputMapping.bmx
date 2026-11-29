' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses PCGameInputMapping MotionLaptopDefaultGameInputMapping InputToGameKeyMapping

Type MotionLaptopGameInputMapping Extends PCGameInputMapping

    Method jinit_MotionLaptopGameInputMapping:MotionLaptopGameInputMapping()
        Self.jinit_PCGameInputMapping()
        Return Self
    End Method
    

    Method getDefault:InputToGameKeyMapping()
        Return New MotionLaptopDefaultGameInputMapping.jinit_MotionLaptopDefaultGameInputMapping().getInputMapping()
    End Method
End Type

Type MotionLaptopGameInputMapping_S
    Global jinst:MotionLaptopGameInputMapping_S

    Function jc:MotionLaptopGameInputMapping_S()
        If jinst = Null Then
            jinst = New MotionLaptopGameInputMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

