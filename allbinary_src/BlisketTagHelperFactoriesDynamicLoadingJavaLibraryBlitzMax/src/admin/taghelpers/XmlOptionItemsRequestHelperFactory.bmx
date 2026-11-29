' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type XmlOptionItemsRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_XmlOptionItemsRequestHelperFactory:XmlOptionItemsRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(XmlOptionItemsRequestHelperFactory_S.jc().FACTORYNAME, XmlOptionItemsRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type XmlOptionItemsRequestHelperFactory_S
    Global jinst:XmlOptionItemsRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:XmlOptionItemsRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New XmlOptionItemsRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.XmlOptionItemsRequestHelper"
        Self.FACTORYNAME = "XmlOptionHelperFactory"
    End Method
End Type

