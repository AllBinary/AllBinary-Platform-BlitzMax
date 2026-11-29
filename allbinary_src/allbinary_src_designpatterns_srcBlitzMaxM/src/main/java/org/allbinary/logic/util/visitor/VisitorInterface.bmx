' Generated Code Do Not Modify
' package org.allbinary.logic.util.visitor
' juses

Interface VisitorInterface
    Method visit:Object(anyType:Object)
End Interface

Type VisitorInterface_S
    Global jinst:VisitorInterface_S

    Function jc:VisitorInterface_S()
        If jinst = Null Then
            jinst = New VisitorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

