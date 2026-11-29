' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type BasicTextEmailHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_BasicTextEmailHelperFactory:BasicTextEmailHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(BasicTextEmailHelperFactory_S.jc().FACTORYNAME, BasicTextEmailHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type BasicTextEmailHelperFactory_S
    Global jinst:BasicTextEmailHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:BasicTextEmailHelperFactory_S()
        If jinst = Null Then
            jinst = New BasicTextEmailHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.BasicTextEmailHelper"
        Self.FACTORYNAME = "BasicTextEmailHelperFactory"
    End Method
End Type

