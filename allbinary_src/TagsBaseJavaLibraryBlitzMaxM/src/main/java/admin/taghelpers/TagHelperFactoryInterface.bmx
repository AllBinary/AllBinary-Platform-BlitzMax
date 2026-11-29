' Generated Code Do Not Modify
' package admin.taghelpers
' juses HashMap PageContext Exception LicensingException

Interface TagHelperFactoryInterface
    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
End Interface

Type TagHelperFactoryInterface_S
    Global jinst:TagHelperFactoryInterface_S

    Function jc:TagHelperFactoryInterface_S()
        If jinst = Null Then
            jinst = New TagHelperFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

