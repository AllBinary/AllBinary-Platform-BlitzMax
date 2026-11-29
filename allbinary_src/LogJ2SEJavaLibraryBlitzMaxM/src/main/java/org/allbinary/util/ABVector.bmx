' Generated Code Do Not Modify
' package org.allbinary.util
' juses Vector

Type ABVector Extends Vector

    Method jinit_ABVector:ABVector()
        Self.jinit_Vector()
        Return Self
    End Method
End Type

Type ABVector_S
    Global jinst:ABVector_S

    Function jc:ABVector_S()
        If jinst = Null Then
            jinst = New ABVector_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

