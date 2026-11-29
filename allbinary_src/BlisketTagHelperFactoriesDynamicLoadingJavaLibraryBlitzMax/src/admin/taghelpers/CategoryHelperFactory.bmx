' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type CategoryHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_CategoryHelperFactory:CategoryHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(CategoryHelperFactory_S.jc().FACTORYNAME, CategoryHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type CategoryHelperFactory_S
    Global jinst:CategoryHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:CategoryHelperFactory_S()
        If jinst = Null Then
            jinst = New CategoryHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.CategoryHelper"
        Self.FACTORYNAME = "CategoryHelperFactory"
    End Method
End Type

