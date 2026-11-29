' Generated Code Do Not Modify
' package org.allbinary.input
' juses AllBinarySensor

Type NoAllBinarySensor Extends AllBinarySensor
    

    Method jinit_NoAllBinarySensor:NoAllBinarySensor()
        Self.jinit_AllBinarySensor()
        Return Self
    End Method
End Type

Type NoAllBinarySensor_S
    Global jinst:NoAllBinarySensor_S
    Field instance:NoAllBinarySensor

    Function jc:NoAllBinarySensor_S()
        If jinst = Null Then
            jinst = New NoAllBinarySensor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NoAllBinarySensor.jinit_NoAllBinarySensor()
    End Method
    

    Function getInstance:NoAllBinarySensor()
        Return NoAllBinarySensor_S.jc().instance
    End Function
End Type

