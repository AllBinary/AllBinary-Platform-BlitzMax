' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type CategoryRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_CategoryRequestHelperFactory:CategoryRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(CategoryRequestHelperFactory_S.jc().FACTORYNAME, CategoryRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type CategoryRequestHelperFactory_S
    Global jinst:CategoryRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:CategoryRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New CategoryRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.CategoryRequestHelper"
        Self.FACTORYNAME = "CategoryRequestHelperFactory"
    End Method
End Type

