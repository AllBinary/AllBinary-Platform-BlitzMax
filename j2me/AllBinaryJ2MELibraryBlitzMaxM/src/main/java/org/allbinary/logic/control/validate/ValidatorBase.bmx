' Generated Code Do Not Modify
' package org.allbinary.logic.control.validate
' juses ValidatorBaseInterface BooleanFactory JBoolean StringUtil StdUtil ABHashtable BasicArrayListUtil BasicArrayList

Type ValidatorBase Extends JObject Implements ValidatorBaseInterface
    

    Method jinit_ValidatorBase:ValidatorBase()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Return BooleanFactory_S.getInstance().TRUE_
    End Method
    

    Method validationInfo:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method toHashtable:ABHashtable()
        Return StdUtil_S.getInstance().NULL_TABLE
    End Method
    

    Method toList:BasicArrayList()
        Return BasicArrayListUtil_S.getInstance().getImmutableInstance()
    End Method
End Type

Type ValidatorBase_S
    Global jinst:ValidatorBase_S
    Field instance:ValidatorBase

    Function jc:ValidatorBase_S()
        If jinst = Null Then
            jinst = New ValidatorBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ValidatorBase.jinit_ValidatorBase()
    End Method
    

    Function getInstance:ValidatorBase()
        Return ValidatorBase_S.jc().instance
    End Function
End Type

