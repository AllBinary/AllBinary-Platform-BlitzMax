' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type BasicGroupItemsHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_BasicGroupItemsHelperFactory:BasicGroupItemsHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(BasicGroupItemsHelperFactory_S.jc().FACTORYNAME, BasicGroupItemsHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type BasicGroupItemsHelperFactory_S
    Global jinst:BasicGroupItemsHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:BasicGroupItemsHelperFactory_S()
        If jinst = Null Then
            jinst = New BasicGroupItemsHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.BasicGroupItemsHelper"
        Self.FACTORYNAME = "BasicGroupItemsHelperFactory"
    End Method
End Type

