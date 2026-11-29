' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperInterface CommonStrings

Type TagHelper Extends JObject Implements TagHelperInterface
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TagHelper()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_TagHelper:TagHelper()
        Self.jfields_TagHelper()
        Return Self
    End Method
End Type

Type TagHelper_S
    Global jinst:TagHelper_S

    Function jc:TagHelper_S()
        If jinst = Null Then
            jinst = New TagHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

