' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type QuoteHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_QuoteHelperFactory:QuoteHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(QuoteHelperFactory_S.jc().FACTORYNAME, QuoteHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type QuoteHelperFactory_S
    Global jinst:QuoteHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:QuoteHelperFactory_S()
        If jinst = Null Then
            jinst = New QuoteHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.QuoteHelper"
        Self.FACTORYNAME = "QuoteHelperFactory"
    End Method
End Type

