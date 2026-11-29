' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type InitHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_InitHelperFactory:InitHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(InitHelperFactory_S.jc().FACTORYNAME, InitHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type InitHelperFactory_S
    Global jinst:InitHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:InitHelperFactory_S()
        If jinst = Null Then
            jinst = New InitHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.InitHelper"
        Self.FACTORYNAME = "InitHelperFactory"
    End Method
End Type

