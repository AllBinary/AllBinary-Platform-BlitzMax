' Generated Code Do Not Modify
' package org.allbinary.view
' juses ViewPositionBase Exception

Interface ViewPositionFactoryInterface
    Method getInstance:ViewPositionBase()
End Interface

Type ViewPositionFactoryInterface_S
    Global jinst:ViewPositionFactoryInterface_S

    Function jc:ViewPositionFactoryInterface_S()
        If jinst = Null Then
            jinst = New ViewPositionFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

