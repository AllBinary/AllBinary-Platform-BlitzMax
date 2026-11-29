' Generated Code Do Not Modify
' package taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext Exception LicensingException

Type ViewHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_ViewHelperFactory:ViewHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(propertiesHashMap:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(ViewHelperFactory_S.jc().FACTORYNAME, ViewHelperFactory_S.jc().CLASSNAME, propertiesHashMap, pageContext_l)
    End Method
End Type

Type ViewHelperFactory_S
    Global jinst:ViewHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:ViewHelperFactory_S()
        If jinst = Null Then
            jinst = New ViewHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "taghelpers.ViewHelper"
        Self.FACTORYNAME = "taghelpers.ViewHelperFactory"
    End Method
End Type

