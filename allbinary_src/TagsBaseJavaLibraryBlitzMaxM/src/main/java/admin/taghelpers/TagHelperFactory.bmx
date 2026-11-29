' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface CommonStrings RuntimeException HashMap PageContext Exception LicensingException

Type TagHelperFactory Extends JObject Implements TagHelperFactoryInterface
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TagHelperFactory()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_TagHelperFactory:TagHelperFactory()
        Self.jfields_TagHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type TagHelperFactory_S
    Global jinst:TagHelperFactory_S

    Function jc:TagHelperFactory_S()
        If jinst = Null Then
            jinst = New TagHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

