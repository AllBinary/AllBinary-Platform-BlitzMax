' Generated Code Do Not Modify
' package org.allbinary.logic.util.event
' juses AllBinaryEventObject

Interface AllBinaryEventObjectFactoryInterface
    Method getInstance:AllBinaryEventObject()
End Interface

Type AllBinaryEventObjectFactoryInterface_S
    Global jinst:AllBinaryEventObjectFactoryInterface_S

    Function jc:AllBinaryEventObjectFactoryInterface_S()
        If jinst = Null Then
            jinst = New AllBinaryEventObjectFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

