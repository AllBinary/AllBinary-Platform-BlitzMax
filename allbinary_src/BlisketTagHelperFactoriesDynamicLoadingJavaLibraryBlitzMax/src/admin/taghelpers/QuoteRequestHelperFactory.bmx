' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type QuoteRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_QuoteRequestHelperFactory:QuoteRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(QuoteRequestHelperFactory_S.jc().FACTORYNAME, QuoteRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type QuoteRequestHelperFactory_S
    Global jinst:QuoteRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:QuoteRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New QuoteRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.QuoteRequestHelper"
        Self.FACTORYNAME = "QuodeRequestHelperFactory"
    End Method
End Type

