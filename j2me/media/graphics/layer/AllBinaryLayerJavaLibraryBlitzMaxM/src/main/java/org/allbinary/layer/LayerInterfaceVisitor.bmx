' Generated Code Do Not Modify
' package org.allbinary.layer
' juses AllBinaryLayer Exception

Interface LayerInterfaceVisitor
    Method visit(layerInterface:AllBinaryLayer)
End Interface

Type LayerInterfaceVisitor_S
    Global jinst:LayerInterfaceVisitor_S

    Function jc:LayerInterfaceVisitor_S()
        If jinst = Null Then
            jinst = New LayerInterfaceVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

