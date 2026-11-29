' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type StaticPagesRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_StaticPagesRequestHelperFactory:StaticPagesRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(StaticPagesRequestHelperFactory_S.jc().FACTORYNAME, StaticPagesRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type StaticPagesRequestHelperFactory_S
    Global jinst:StaticPagesRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:StaticPagesRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New StaticPagesRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.StaticPagesRequestHelper"
        Self.FACTORYNAME = "StaticPagesRequestHelperFactory"
    End Method
End Type

