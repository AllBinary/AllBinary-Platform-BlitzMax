' Generated Code Do Not Modify
' package org.allbinary.business.user
' juses Serializable UserInterface HashMap Exception

Interface UserFactoryInterface Extends Serializable
    Method getInstance:UserInterface(hashMap_l:HashMap)
End Interface

Type UserFactoryInterface_S
    Global jinst:UserFactoryInterface_S

    Function jc:UserFactoryInterface_S()
        If jinst = Null Then
            jinst = New UserFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

