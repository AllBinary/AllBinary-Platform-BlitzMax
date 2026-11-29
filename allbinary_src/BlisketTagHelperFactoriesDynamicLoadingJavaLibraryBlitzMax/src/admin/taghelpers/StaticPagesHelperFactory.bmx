' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type StaticPagesHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_StaticPagesHelperFactory:StaticPagesHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(StaticPagesHelperFactory_S.jc().FACTORYNAME, StaticPagesHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type StaticPagesHelperFactory_S
    Global jinst:StaticPagesHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:StaticPagesHelperFactory_S()
        If jinst = Null Then
            jinst = New StaticPagesHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.StaticPagesHelper"
        Self.FACTORYNAME = "StaticPagesHelperFactory"
    End Method
End Type

