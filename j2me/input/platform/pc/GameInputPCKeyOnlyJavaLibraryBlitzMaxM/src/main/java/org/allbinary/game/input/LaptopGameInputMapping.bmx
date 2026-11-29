' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses PCGameInputMapping LaptopDefaultGameInputMapping InputToGameKeyMapping

Type LaptopGameInputMapping Extends PCGameInputMapping

    Method jinit_LaptopGameInputMapping:LaptopGameInputMapping()
        Self.jinit_PCGameInputMapping()
        Return Self
    End Method
    

    Method getDefault:InputToGameKeyMapping()
        Return New LaptopDefaultGameInputMapping.jinit_LaptopDefaultGameInputMapping().getInputMapping()
    End Method
End Type

Type LaptopGameInputMapping_S
    Global jinst:LaptopGameInputMapping_S

    Function jc:LaptopGameInputMapping_S()
        If jinst = Null Then
            jinst = New LaptopGameInputMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

