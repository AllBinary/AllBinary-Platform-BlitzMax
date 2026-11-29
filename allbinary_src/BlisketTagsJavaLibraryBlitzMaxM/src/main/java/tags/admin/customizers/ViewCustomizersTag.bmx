' Generated Code Do Not Modify
' package tags.admin.customizers
' juses StoreValidationTransformTag AbResponseHandler Exception JspTagException

Type ViewCustomizersTag Extends StoreValidationTransformTag
    

    Method jinit_ViewCustomizersTag:ViewCustomizersTag()
        Self.jinit_StoreValidationTransformTag()
        Return Self
    End Method
    

    Method doStartTag:Int()
        Try
            Self.setName("Add Validation Customizers View")
            Self.setObjectFile("views.admin.customizers.CustomizersValidationView")
            Return Super.doStartTag()
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return StoreValidationTransformTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type ViewCustomizersTag_S
    Global jinst:ViewCustomizersTag_S

    Function jc:ViewCustomizersTag_S()
        If jinst = Null Then
            jinst = New ViewCustomizersTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

