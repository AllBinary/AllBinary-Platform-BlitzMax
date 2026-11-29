' Generated Code Do Not Modify
' package org.allbinary.layer
' juses

Interface NamedInterface
    Method getName:String()
End Interface

Type NamedInterface_S
    Global jinst:NamedInterface_S

    Function jc:NamedInterface_S()
        If jinst = Null Then
            jinst = New NamedInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

