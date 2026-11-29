' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type LogHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_LogHelperFactory:LogHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(LogHelperFactory_S.jc().FACTORYNAME, LogHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type LogHelperFactory_S
    Global jinst:LogHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:LogHelperFactory_S()
        If jinst = Null Then
            jinst = New LogHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.LogHelper"
        Self.FACTORYNAME = "LogelperFactory"
    End Method
End Type

