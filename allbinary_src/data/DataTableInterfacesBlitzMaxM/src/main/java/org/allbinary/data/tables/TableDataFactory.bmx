' Generated Code Do Not Modify
' package org.allbinary.data.tables
' juses JInteger CommonPhoneStrings

Type TableDataFactory Extends JObject
    Field INTEGER_MAX_VALUE_STRING:String
    Field ZERO_STRING:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TableDataFactory()
        Self.INTEGER_MAX_VALUE_STRING = JInteger_S.toString(JInteger_S.jc().MAX_VALUE)
        Self.ZERO_STRING = CommonPhoneStrings_S.getInstance().ZERO
    End Method

    Method jinit_TableDataFactory:TableDataFactory()
        Self.jfields_TableDataFactory()
        Return Self
    End Method
End Type

Type TableDataFactory_S
    Global jinst:TableDataFactory_S
    Field instance:TableDataFactory

    Function jc:TableDataFactory_S()
        If jinst = Null Then
            jinst = New TableDataFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TableDataFactory.jinit_TableDataFactory()
    End Method
    

    Function getInstance:TableDataFactory()
        Return TableDataFactory_S.jc().instance
    End Function
End Type

