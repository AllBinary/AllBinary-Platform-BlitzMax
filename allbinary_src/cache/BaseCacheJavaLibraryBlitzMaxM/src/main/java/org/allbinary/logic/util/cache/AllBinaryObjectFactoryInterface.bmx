' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses

Interface AllBinaryObjectFactoryInterface
    Method getInstance:Object()
End Interface

Type AllBinaryObjectFactoryInterface_S
    Global jinst:AllBinaryObjectFactoryInterface_S

    Function jc:AllBinaryObjectFactoryInterface_S()
        If jinst = Null Then
            jinst = New AllBinaryObjectFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

