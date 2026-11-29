' Generated Code Do Not Modify
' package org.allbinary.input
' juses

Interface AllBinarySensorListener
    Method onSensorChange()
End Interface

Type AllBinarySensorListener_S
    Global jinst:AllBinarySensorListener_S

    Function jc:AllBinarySensorListener_S()
        If jinst = Null Then
            jinst = New AllBinarySensorListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

