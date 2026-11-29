' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.request
' juses HashMap

Interface RequestMapInterface
    Method getRequestHashMap:HashMap()
End Interface

Type RequestMapInterface_S
    Global jinst:RequestMapInterface_S

    Function jc:RequestMapInterface_S()
        If jinst = Null Then
            jinst = New RequestMapInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

