' Generated Code Do Not Modify
' package org.allbinary.layer
' juses AllBinaryLayer Exception

Interface AllBinaryLayerFactoryInterface
    Method getInstance:AllBinaryLayer()
End Interface

Type AllBinaryLayerFactoryInterface_S
    Global jinst:AllBinaryLayerFactoryInterface_S

    Function jc:AllBinaryLayerFactoryInterface_S()
        If jinst = Null Then
            jinst = New AllBinaryLayerFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

