' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type SpecialItemsHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_SpecialItemsHelperFactory:SpecialItemsHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(SpecialItemsHelperFactory_S.jc().FACTORYNAME, SpecialItemsHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type SpecialItemsHelperFactory_S
    Global jinst:SpecialItemsHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:SpecialItemsHelperFactory_S()
        If jinst = Null Then
            jinst = New SpecialItemsHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.SpecialItemsHelper"
        Self.FACTORYNAME = "SpecialItemsHelperFactory"
    End Method
End Type

