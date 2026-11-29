' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type XmlOptionItemsHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_XmlOptionItemsHelperFactory:XmlOptionItemsHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(XmlOptionItemsHelperFactory_S.jc().FACTORYNAME, XmlOptionItemsHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type XmlOptionItemsHelperFactory_S
    Global jinst:XmlOptionItemsHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:XmlOptionItemsHelperFactory_S()
        If jinst = Null Then
            jinst = New XmlOptionItemsHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.XmlOptionItemsHelper"
        Self.FACTORYNAME = "XmlOptionHelperFactory"
    End Method
End Type

