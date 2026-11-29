' Generated Code Do Not Modify
' package org.allbinary.logic.control.validate
' juses JBoolean ABHashtable BasicArrayList

Interface ValidatorBaseInterface
    Method isValid:JBoolean()
    Method validationInfo:String()
    Method toHashtable:ABHashtable()
    Method toList:BasicArrayList()
End Interface

Type ValidatorBaseInterface_S
    Global jinst:ValidatorBaseInterface_S

    Function jc:ValidatorBaseInterface_S()
        If jinst = Null Then
            jinst = New ValidatorBaseInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

