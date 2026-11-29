' Generated Code Do Not Modify
' package org.allbinary.business.category.properties
' juses CategoryPropertiesInterface

Interface CategoryPropertiesFactoryInterface
    Method getInstance:CategoryPropertiesInterface()
End Interface

Type CategoryPropertiesFactoryInterface_S
    Global jinst:CategoryPropertiesFactoryInterface_S

    Function jc:CategoryPropertiesFactoryInterface_S()
        If jinst = Null Then
            jinst = New CategoryPropertiesFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

