' Generated Code Do Not Modify
' package org.allbinary.init
' juses Exception

Interface UpdateInterface
    Method update()
End Interface

Type UpdateInterface_S
    Global jinst:UpdateInterface_S

    Function jc:UpdateInterface_S()
        If jinst = Null Then
            jinst = New UpdateInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

