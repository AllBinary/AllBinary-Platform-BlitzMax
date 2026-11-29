' Generated Code Do Not Modify
' package org.allbinary.android
' juses JInteger Build

Type AndroidInfoFactory Extends JObject
    Field version_AndroidInfoFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AndroidInfoFactory()
        Self.version_AndroidInfoFactory = JInteger_S.parseInt(Build_S.jc().VERSION.SDK)
    End Method

    Method jinit_AndroidInfoFactory:AndroidInfoFactory()
        Self.jfields_AndroidInfoFactory()
        Return Self
    End Method
    

    Method getVersion:Int()
        Return Self.version_AndroidInfoFactory
    End Method
End Type

Type AndroidInfoFactory_S
    Global jinst:AndroidInfoFactory_S
    Field instance:AndroidInfoFactory

    Function jc:AndroidInfoFactory_S()
        If jinst = Null Then
            jinst = New AndroidInfoFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AndroidInfoFactory.jinit_AndroidInfoFactory()
    End Method
    

    Function getInstance:AndroidInfoFactory()
        Return AndroidInfoFactory_S.jc().instance
    End Function
End Type

