' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses

Interface IdentifierInterface
    Method getId:Int()
End Interface

Type IdentifierInterface_S
    Global jinst:IdentifierInterface_S

    Function jc:IdentifierInterface_S()
        If jinst = Null Then
            jinst = New IdentifierInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

